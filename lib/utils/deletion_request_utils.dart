import 'package:cloud_firestore/cloud_firestore.dart';

/// A pending match-deletion request nobody answers expires after this long
/// (client-side only; the server never reads this).
const int deletionRequestExpiryDays = 3;

/// Returns [deletionRequest] unless it is a *pending* request older than
/// [deletionRequestExpiryDays], in which case it behaves as if there were no
/// request at all (the card goes back to its default state and a new request
/// can be sent, overwriting the old one — the Firestore rules already allow
/// that). Accepted/rejected results are never expired here.
Map<String, dynamic>? activeDeletionRequest(dynamic deletionRequest) {
  if (deletionRequest is! Map) return null;
  final dr = Map<String, dynamic>.from(deletionRequest);
  if (dr['status'] == 'pending') {
    final createdAt = dr['createdAt'];
    // A null createdAt is a just-written server timestamp not resolved yet.
    if (createdAt is Timestamp &&
        DateTime.now().difference(createdAt.toDate()).inDays >=
            deletionRequestExpiryDays) {
      return null;
    }
  }
  return dr;
}
