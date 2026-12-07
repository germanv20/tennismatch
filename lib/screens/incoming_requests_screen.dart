import 'package:cloud_firestore/cloud_firestore.dart';
import '../utils/request_expiry_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tennismatch/gen_l10n/app_localizations.dart';
import 'player_profile_view_screen.dart';
import '../widgets/empty_state.dart';
import '../utils/name_utils.dart';
import '../main.dart';

/// Thin Scaffold+AppBar wrapper around [IncomingRequestsList] — kept as its
/// own screen (rather than folding entirely into MatchRequestsScreen) since
/// it's still pushed directly from several places where jumping straight to
/// Incoming (not a tabbed chooser) is the right behavior: a notification
/// tap (main.dart), the bell dropdown (home_screen.dart), and the "sent you
/// a request" card on Available Players. MatchRequestsScreen (the combined
/// Home-screen tile) embeds [IncomingRequestsList] directly instead of
/// pushing this screen, to avoid a nested AppBar inside its TabBarView.
class IncomingRequestsScreen extends StatelessWidget {
  const IncomingRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.incomingRequests), // 'Incoming Match Requests'
      ),
      body: const IncomingRequestsList(),
    );
  }
}

/// The actual incoming-requests list — no Scaffold/AppBar of its own, so it
/// can be embedded either inside [IncomingRequestsScreen] (see above) or
/// directly as a tab inside MatchRequestsScreen.
class IncomingRequestsList extends StatelessWidget {
  const IncomingRequestsList({super.key});

  Future<void> updateRequestStatus(
    DocumentReference requestRef,
    String status,
  ) async {
    // 1️⃣ Read current state FIRST
    final requestSnapshot = await requestRef.get();
    final data = requestSnapshot.data() as Map<String, dynamic>;

    // 🚨 Prevent duplicate processing
    if (data['status'] != 'pending') return;

    final batch = FirebaseFirestore.instance.batch();

    // 2️⃣ Update request status
    // seenBySender starts false so the sender's notification bell can flag
    // this outcome (accepted/rejected) until they've actually viewed it —
    // see home_screen.dart's bell dropdown, which flips it back to true.
    // respondedAt records when the outcome actually happened (createdAt is
    // the original request's timestamp, which could be days earlier), so
    // the bell dropdown can sort by real recency of the notification itself.
    batch.update(requestRef, {
      'status': status,
      'seenBySender': false,
      'respondedAt': FieldValue.serverTimestamp(),
    });

    // 3️⃣ If accepted → create match
    if (status == 'accepted') {
      final matchRef =
          FirebaseFirestore.instance.collection('matches').doc();

      batch.set(matchRef, {
        'players': [
          data['fromUid'],
          data['toUid'],
        ],
        'player1Uid': data['fromUid'],
        'player2Uid': data['toUid'],
        'createdAt': FieldValue.serverTimestamp(),
        'status': 'confirmed',

        'lastMessage': '',
        'lastMessageTime': FieldValue.serverTimestamp(),
        'lastSenderUid': null,

        'notifiedPlayers': [],
      });
    }

    // 🔥 Commit once
    await batch.commit();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final currentUser = FirebaseAuth.instance.currentUser!;

    return Builder(
        builder: (scaffoldContext) {
          return SafeArea(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('match_requests')
                  .where('toUid', isEqualTo: currentUser.uid)
                  .where('status', isEqualTo: 'pending')
                  .orderBy('createdAt', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(
                  child: Text(
                    '${loc.errorPrefix}: ${snapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                );
              }

              final freshDocs = freshRequestDocs(snapshot.data);
              if (!snapshot.hasData || freshDocs.isEmpty) {
                return EmptyState(
                  icon: Icons.mail_outline,
                  title: loc.noIncomingRequests, // "No incoming requests"
                  subtitle: loc.incomingRequestsSubtitle, // "Match requests you receive will appear here"
                );
              }

              debugPrint('📥 Incoming docs count: ${snapshot.data!.docs.length}');
              debugPrint('👤 Current UID: ${FirebaseAuth.instance.currentUser!.uid}');

              final requests = freshDocs;

              return ListView.builder(
                itemCount: requests.length,
                itemBuilder: (context, index) {
                  final request = requests[index];
                  final data = request.data() as Map<String, dynamic>;

                  return FutureBuilder<DocumentSnapshot>(
                    future: FirebaseFirestore.instance
                        .collection('users')
                        .doc(data['fromUid'])
                        .get(),
                    builder: (context, userSnapshot) {
                      if (!userSnapshot.hasData) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          child: Card(
                            child: ListTile(
                              leading: CircleAvatar(
                                child: Icon(Icons.person),
                              ),
                              title: SizedBox(
                                height: 12,
                                child: LinearProgressIndicator(),
                              ),
                            ),
                          ),
                        );
                      }

                      final userData =
                          userSnapshot.data!.data() as Map<String, dynamic>;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        child: Card(
                          margin: const EdgeInsets.all(12),
                          child: ListTile(
                            onTap: () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => PlayerProfileViewScreen(
                                    userData: userData,
                                    showActions: true,
                                    requestRef: request.reference,
                                    onAccept: () async {
                                      try {
                                        await updateRequestStatus(
                                          request.reference,
                                          'accepted',
                                        );
                                      } catch (e) {
                                        debugPrint('❌ Error accepting request: $e');

                                        if (!context.mounted) return;

                                        ScaffoldMessenger.of(scaffoldContext).showSnackBar(
                                          SnackBar(content: Text('Something went wrong')),
                                        );
                                      }
                                    },
                                    onReject: () async {
                                      try {
                                        await updateRequestStatus(
                                          request.reference,
                                          'rejected',
                                        );
                                      } catch (e) {
                                        debugPrint('❌ Error rejecting request: $e');

                                        if (!context.mounted) return;

                                        ScaffoldMessenger.of(scaffoldContext).showSnackBar(
                                          const SnackBar(content: Text('Something went wrong')),
                                        );
                                      }
                                    },
                                  ),
                                ),
                              );

                              debugPrint("👉 Result from profile screen: $result");

                             if (result == 'accepted' || result == 'rejected') {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                Future.delayed(const Duration(milliseconds: 300), () {

                                  debugPrint("🔥 Showing snackbar");

                                  rootScaffoldMessengerKey.currentState?.clearSnackBars();
                                  rootScaffoldMessengerKey.currentState?.showSnackBar(
                                    SnackBar(
                                      backgroundColor:
                                          result == 'accepted' ? Colors.green : Colors.red,
                                      content: Text(
                                        result == 'accepted'
                                            ? loc.matchRequestAccepted
                                            : loc.matchRequestRejected,
                                      ),
                                    ),
                                  );
                                });
                              });
                            }

                            },
                            leading: CircleAvatar(
                              backgroundImage: (userData['photoUrl'] != null &&
                                      userData['photoUrl'].toString().isNotEmpty)
                                  ? NetworkImage(userData['photoUrl'])
                                  : null,
                              child: userData['photoUrl'] == null
                                  ? const Icon(Icons.person)
                                  : null,
                            ),
                            title: Text(
                              formatNameDisplay(userData['name'] ?? loc.unknown),
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ), // Unknown
                            subtitle: Text(loc.wantsToPlayMatch), // 'Wants to play a match'

                            trailing: const Icon(Icons.arrow_forward_ios),

                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
