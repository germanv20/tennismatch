import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'city_utils.dart';

/// City suggestions for the profile city field.
///
/// Two sources, merged per country:
///  1. The list bundled in the app (`assets/data/cities.json`, built from
///     GeoNames by `tools/build_cities.py`).
///  2. Cities approved by the app owner in the Firestore `cities`
///     collection (status == 'approved'), loaded once per country per
///     session. That is how a city missing from the bundled list reaches
///     everyone without an app release.
///
/// Matching ignores accents and case ("bogota" finds "Bogotá").
class CityCatalog {
  static Map<String, List<String>>? _bundled;
  static final Map<String, List<String>> _approved = {};

  /// Loads the bundled list (once) and the approved cities for
  /// [countryCode] (once per country). Safe to call repeatedly.
  static Future<void> load(String? countryCode) async {
    if (_bundled == null) {
      try {
        final raw = await rootBundle.loadString('assets/data/cities.json');
        final decoded = json.decode(raw) as Map<String, dynamic>;
        _bundled = decoded.map(
          (k, v) => MapEntry(k, List<String>.from(v as List)),
        );
      } catch (e) {
        debugPrint('City list failed to load: $e');
        _bundled = {};
      }
    }
    final cc = countryCode?.toUpperCase();
    if (cc == null || cc.isEmpty || _approved.containsKey(cc)) return;
    try {
      final snap = await FirebaseFirestore.instance
          .collection('cities')
          .where('countryCode', isEqualTo: cc)
          .where('status', isEqualTo: 'approved')
          .get();
      _approved[cc] = snap.docs
          .map((d) => (d.data()['name'] as String?)?.trim() ?? '')
          .where((n) => n.isNotEmpty)
          .toList();
    } catch (e) {
      debugPrint('Approved cities failed to load: $e');
      _approved[cc] = [];
    }
  }

  static List<String> _all(String cc) => [
        ...?_bundled?[cc],
        ...?_approved[cc],
      ];

  /// Up to [limit] cities of [countryCode] matching [query]: names that
  /// start with the text first, then names that contain it.
  static List<String> search(String? countryCode, String query,
      {int limit = 8}) {
    final cc = countryCode?.toUpperCase();
    final q = normalizeCityForComparison(query);
    if (cc == null || q.isEmpty) return const [];
    final starts = <String>[];
    final contains = <String>[];
    final seen = <String>{};
    for (final name in _all(cc)) {
      final n = normalizeCityForComparison(name);
      if (!seen.add(n)) continue;
      if (n.startsWith(q)) {
        starts.add(name);
      } else if (n.contains(q)) {
        contains.add(name);
      }
    }
    starts.sort();
    contains.sort();
    return [...starts, ...contains].take(limit).toList();
  }

  /// The catalog's spelling of [text] for [countryCode] when it is an
  /// exact match (ignoring accents/case), else null (= a custom city).
  static String? canonical(String? countryCode, String text) {
    final cc = countryCode?.toUpperCase();
    final q = normalizeCityForComparison(text);
    if (cc == null || q.isEmpty) return null;
    for (final name in _all(cc)) {
      if (normalizeCityForComparison(name) == q) return name;
    }
    return null;
  }

  /// Tells the server a user saved a city that is not in the catalog, so it
  /// lands in the owner's review list (`cities` collection, status
  /// 'pending'). Fire-and-forget: a failure never affects saving the profile.
  static Future<void> reportCustomCity(String city, String? countryCode) async {
    final cc = countryCode?.toUpperCase();
    if (cc == null || cc.isEmpty || city.trim().isEmpty) return;
    try {
      await FirebaseFunctions.instance
          .httpsCallable('reportCustomCity')
          .call({'city': city.trim(), 'countryCode': cc});
    } catch (e) {
      debugPrint('reportCustomCity failed: $e');
    }
  }

  /// Resolves what to store for the text the user ended up with: the
  /// catalog's canonical spelling when it matches, else the text itself
  /// with the first letter capitalized (same rule the old free-text field
  /// used). [isCustom] is true when it is not in the catalog.
  static ({String city, bool isCustom}) resolve(
      String? countryCode, String text) {
    final trimmed = text.trim();
    final canon = canonical(countryCode, trimmed);
    if (canon != null) return (city: canon, isCustom: false);
    final formatted = trimmed.isEmpty
        ? trimmed
        : trimmed[0].toUpperCase() + trimmed.substring(1);
    return (city: formatted, isCustom: trimmed.isNotEmpty);
  }
}
