import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../screens/match_details_screen.dart';
import 'name_utils.dart';

/// Opens the Match Details screen for a completed regular match, building the
/// same arguments `match_history_screen.dart` builds (sets flipped so the
/// viewer is always player 1). Shared by the Home bell and the push
/// notification tap for deletion requests.
Future<void> openMatchDetailsById(
  NavigatorState navigator,
  String matchId, {
  String? fallbackMyName,
}) async {
  final me = FirebaseAuth.instance.currentUser?.uid;
  if (me == null) return;
  final doc = await FirebaseFirestore.instance
      .collection('matches')
      .doc(matchId)
      .get();
  final match = doc.data();
  if (match == null || !navigator.mounted) return;

  final List players = match['players'] ?? [];
  final playerNames = (match['playerNames'] as Map?) ?? {};
  final opponentUid = players.firstWhere((u) => u != me, orElse: () => '');
  final opponentName =
      formatNameDisplay((playerNames[opponentUid] ?? '').toString());
  final myName = formatNameDisplay(
      (playerNames[me] ?? fallbackMyName ?? '').toString());
  final summary = match['summary'] as Map<String, dynamic>? ?? {};
  final result = match['result'] as Map<String, dynamic>? ?? {};
  final Timestamp? dateTs =
      summary['matchDate'] as Timestamp? ?? result['matchDate'] as Timestamp?;

  // Sets are stored from player 1's side; flip so "me" is always p1.
  final bool meIsP1 = match['player1Uid'] == me;
  final List rawSets = result['sets'] ?? [];
  final List sets = meIsP1
      ? rawSets
      : rawSets.map((s) {
          final f = <String, dynamic>{'p1': s['p2'], 'p2': s['p1']};
          if (s['tb1'] != null && s['tb2'] != null) {
            f['tb1'] = s['tb2'];
            f['tb2'] = s['tb1'];
          }
          return f;
        }).toList();

  navigator.push(
    MaterialPageRoute(
      builder: (_) => MatchDetailsScreen(
        matchId: matchId,
        players: players,
        playerName: myName,
        opponentName: opponentName,
        opponentUid: opponentUid,
        sets: sets,
        location: (result['location'] ?? '').toString(),
        duration: ((result['durationMinutes'] ?? 0) as num).toInt(),
        matchDate: dateTs?.toDate() ?? DateTime.now(),
        notes: result['notes']?.toString(),
        scoringMode: result['scoringMode'] as String?,
        superTiebreakDecider: result['superTiebreakDecider'] == true,
      ),
    ),
  );
}
