import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tennismatch/gen_l10n/app_localizations.dart';

import '../utils/name_utils.dart';
import '../utils/scoring_mode_utils.dart';

/// Read-only screen where a registered player confirms or rejects a singles
/// match another player logged against them (status `awaiting_confirmation`,
/// created by the `createLinkedSinglesMatch` Cloud Function). No editing —
/// only Confirm / Reject, both done through `respondLinkedSinglesMatch`.
class LinkedMatchConfirmScreen extends StatefulWidget {
  final String matchId;
  const LinkedMatchConfirmScreen({super.key, required this.matchId});

  @override
  State<LinkedMatchConfirmScreen> createState() =>
      _LinkedMatchConfirmScreenState();
}

class _LinkedMatchConfirmScreenState extends State<LinkedMatchConfirmScreen> {
  bool _busy = false;

  Future<void> _respond(String action, AppLocalizations loc) async {
    if (_busy) return;
    if (action == 'reject') {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(loc.linkedRejectDialogTitle),
          content: Text(loc.linkedRejectDialogBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(loc.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(loc.linkedRejectButton,
                  style: const TextStyle(color: Colors.red)),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }
    setState(() => _busy = true);
    try {
      await FirebaseFunctions.instance
          .httpsCallable('respondLinkedSinglesMatch')
          .call({'matchId': widget.matchId, 'action': action});
      if (!mounted) return;
      final msg = action == 'confirm'
          ? loc.linkedConfirmedSnack
          : loc.linkedRejectedSnack;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
      Navigator.pop(context);
    } on FirebaseFunctionsException catch (e) {
      if (!mounted) return;
      final msg = e.message == 'not_awaiting'
          ? loc.linkedNoLongerPending
          : loc.somethingWentWrong;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
      if (e.message == 'not_awaiting') Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _setText(Map s) {
    final base = '${s['p1']}-${s['p2']}';
    if (s['tb1'] != null && s['tb2'] != null) {
      return '$base (${s['tb1']}-${s['tb2']})';
    }
    return base;
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final me = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      appBar: AppBar(title: Text(loc.linkedConfirmTitle)),
      body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('matches')
            .doc(widget.matchId)
            .snapshots(),
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(child: Text(loc.somethingWentWrong));
          }
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final m = snap.data!.data();
          if (m == null) {
            return Center(child: Text(loc.linkedNoLongerPending));
          }
          final awaiting = m['status'] == 'awaiting_confirmation';
          final iAmOpponent = m['player2Uid'] == me;
          final summary = (m['summary'] as Map?) ?? {};
          final result = (m['result'] as Map?) ?? {};
          final senderName = formatNameDisplay((summary['p1Name'] ?? '').toString());
          final myName = formatNameDisplay((summary['p2Name'] ?? '').toString());
          final sets = (result['sets'] as List?) ?? const [];
          final matchDate = (summary['matchDate'] ?? result['matchDate']) as Timestamp?;
          final confirmBy = m['confirmBy'] as Timestamp?;
          final notes = (result['notes'] ?? '').toString();
          final isTie = m['isTie'] == true;
          final winnerUid = m['winnerUid'];

          String dateStr(DateTime d) => '${d.day}/${d.month}/${d.year}';

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                loc.linkedConfirmQuestion(senderName),
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(senderName,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: winnerUid == m['player1Uid']
                                      ? Colors.green
                                      : null,
                                )),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(myName,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: winnerUid == m['player2Uid']
                                      ? Colors.green
                                      : null,
                                )),
                          ),
                        ],
                      ),
                      const Divider(),
                      for (int i = 0; i < sets.length; i++)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Text(
                            '${loc.setLabel(i + 1)}: ${_setText(sets[i] as Map)}',
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      if (isTie)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(loc.matchEndedAsTie,
                              style: TextStyle(color: Colors.grey[700])),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _info(Icons.sports_tennis,
                  scoringModeDisplayLabel(result['scoringMode'] as String?, loc)),
              if (matchDate != null)
                _info(Icons.calendar_today, dateStr(matchDate.toDate())),
              _info(Icons.location_on_outlined,
                  '${loc.locationLabel}: ${result['location'] ?? ''}'),
              _info(Icons.timer_outlined,
                  '${loc.durationLabel}: ${result['durationMinutes'] ?? 0} ${loc.minutesShort}'),
              if (notes.isNotEmpty) _info(Icons.notes_outlined, notes),
              const SizedBox(height: 16),
              if (awaiting && confirmBy != null)
                Text(
                  loc.linkedAutoConfirmOn(dateStr(confirmBy.toDate())),
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              const SizedBox(height: 16),
              if (!awaiting)
                Text(loc.linkedNoLongerPending,
                    style: TextStyle(color: Colors.grey[700]))
              else if (iAmOpponent) ...[
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _busy ? null : () => _respond('confirm', loc),
                    style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14)),
                    child: _busy
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2))
                        : Text(loc.linkedConfirmButton),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: _busy ? null : () => _respond('reject', loc),
                    style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(vertical: 14)),
                    child: Text(loc.linkedRejectButton),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _info(IconData icon, String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(icon, size: 18, color: Colors.grey[600]),
            const SizedBox(width: 8),
            Expanded(child: Text(text)),
          ],
        ),
      );
}
