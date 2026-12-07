import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Forced updates (Batch F).
///
/// * **Android** — Google Play's *immediate* in-app update: when Play reports a
///   newer version for this install, its full-screen update flow runs and the
///   app can't be used until it finishes. If the user backs out of it (or it
///   fails) [check] returns true so the app shows its own blocking screen
///   with a retry button.
/// * **iOS** — Apple offers no in-app install, so the app asks Apple's public
///   lookup service which version is live in the App Store and, when it is
///   newer than the installed one, blocks with a button that opens the App
///   Store page.
///
/// Everything fails open: any error, timeout or unexpected answer simply lets
/// the user in. Debug builds are never checked.
class AppUpdateService {
  static const String iosBundleId = 'com.germanv20.tennismatch';

  /// Returns true when the user must update before using the app.
  static Future<bool> check() async {
    if (kDebugMode) return false;
    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        return await _androidMustUpdate();
      }
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        return await _iosMustUpdate();
      }
    } catch (e) {
      debugPrint('Update check failed (ignored): $e');
    }
    return false;
  }

  // ── Android ──

  static Future<bool> _androidMustUpdate() async {
    final info = await InAppUpdate.checkForUpdate();
    final available =
        info.updateAvailability == UpdateAvailability.updateAvailable ||
            info.updateAvailability ==
                UpdateAvailability.developerTriggeredUpdateInProgress;
    if (!available || !info.immediateUpdateAllowed) return false;
    return !await _runAndroidImmediate();
  }

  /// Runs Play's immediate flow. True when it finished successfully.
  static Future<bool> _runAndroidImmediate() async {
    final result = await InAppUpdate.performImmediateUpdate();
    return result == AppUpdateResult.success;
  }

  /// Retry button of the blocking screen (Android). Returns true when the
  /// user still has to update.
  static Future<bool> retryAndroid() async {
    try {
      return !await _runAndroidImmediate();
    } catch (e) {
      debugPrint('Retry of the Play update failed: $e');
      return true;
    }
  }

  // ── iOS ──

  static Future<bool> _iosMustUpdate() async {
    final local = (await PackageInfo.fromPlatform()).version;
    final region =
        PlatformDispatcher.instance.locale.countryCode?.toLowerCase();
    final query = StringBuffer('bundleId=$iosBundleId');
    if (region != null && region.isNotEmpty) query.write('&country=$region');

    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 5);
    try {
      final request = await client
          .getUrl(Uri.parse('https://itunes.apple.com/lookup?$query'))
          .timeout(const Duration(seconds: 5));
      final response =
          await request.close().timeout(const Duration(seconds: 5));
      if (response.statusCode != 200) return false;
      final body = await response
          .transform(utf8.decoder)
          .join()
          .timeout(const Duration(seconds: 5));
      final json = jsonDecode(body) as Map<String, dynamic>;
      final results = (json['results'] as List?) ?? const [];
      if (results.isEmpty) return false; // not live in this storefront
      final store = results.first as Map<String, dynamic>;
      final storeVersion = store['version'] as String?;
      if (storeVersion == null || !_isNewer(storeVersion, local)) return false;

      // Never block someone whose iOS is too old to install the new version.
      final minOs = store['minimumOsVersion'] as String?;
      final osMatch = RegExp(r'Version (\d+)(?:\.(\d+))?')
          .firstMatch(Platform.operatingSystemVersion);
      if (minOs != null && osMatch != null) {
        final device = '${osMatch.group(1)}.${osMatch.group(2) ?? '0'}';
        if (_isNewer(minOs, device)) return false;
      }
      return true;
    } finally {
      client.close(force: true);
    }
  }

  /// True when version [a] is greater than [b] (numeric dot-separated).
  static bool _isNewer(String a, String b) {
    List<int> parse(String v) => v
        .split('.')
        .map((p) => int.tryParse(p.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0)
        .toList();
    final pa = parse(a);
    final pb = parse(b);
    final n = pa.length > pb.length ? pa.length : pb.length;
    for (var i = 0; i < n; i++) {
      final x = i < pa.length ? pa[i] : 0;
      final y = i < pb.length ? pb[i] : 0;
      if (x != y) return x > y;
    }
    return false;
  }
}
