import 'package:cloud_firestore/cloud_firestore.dart';

/// Match requests expire 2 days after being sent. The `onMatchRequestExpiry`
/// Cloud Function (hourly) flips the stored status to `expired`, but until it
/// runs a request can look pending for a while, so every reader also treats a
/// pending request older than this as expired on the client.
/// Keep in sync with the 2-day cutoff in `functions/index.js`.
const int matchRequestExpiryDays = 2;

/// True when a *pending* request is already past its expiry time.
/// A null `createdAt` (unresolved server timestamp) counts as fresh.
bool isRequestStale(Object? raw) {
  if (raw is! Map) return false;
  final createdAt = raw['createdAt'];
  if (createdAt is! Timestamp) return false;
  return DateTime.now().difference(createdAt.toDate()) >=
      const Duration(days: matchRequestExpiryDays);
}

/// Filters a query snapshot's docs down to requests that are not stale.
List<QueryDocumentSnapshot> freshRequestDocs(QuerySnapshot? snap) {
  if (snap == null) return const [];
  return snap.docs.where((d) => !isRequestStale(d.data())).toList();
}
