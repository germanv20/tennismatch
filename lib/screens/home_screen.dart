import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';
import '../services/theme_service.dart';
import '../utils/name_utils.dart';
import '../utils/skill_level.dart';
import '../widgets/skill_level_prompt.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'available_players_screen.dart';
import 'match_history_screen.dart';
import 'linked_match_confirm_screen.dart';
import 'match_details_screen.dart';
import 'my_matches_screen.dart';
import 'incoming_requests_screen.dart';
import 'player_statistics_screen.dart';
import 'my_profile_screen.dart';
import 'edit_profile_screen.dart';
import 'about_screen.dart';
import 'achievements_screen.dart';
import '../widgets/achievements_strip.dart';
import '../widgets/profile_photo_reminder.dart';
import '../services/profile_photo_service.dart';
import '../widgets/monthly_recap_card.dart';
import 'log_guest_match_screen.dart'; // NEW
import 'log_doubles_match_screen.dart'; // NEW
import 'ranking_screen.dart';
import 'match_requests_screen.dart';
import '../widgets/home_card.dart';
import '../widgets/app_tour.dart';
import '../widgets/recent_activity_card.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:tennismatch/gen_l10n/app_localizations.dart';
 
const double spaceXS = 4;
const double spaceS = 8;
const double spaceM = 16;
const double spaceL = 24;
const double spaceXL = 32;
 
class NotificationBadge extends StatelessWidget {
  final Widget child;
  final int count;
 
  const NotificationBadge({
    super.key,
    required this.child,
    required this.count,
  });
 
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        if (count > 0)
          Positioned(
            right: 4,
            top: 4,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(
                minWidth: 20,
                minHeight: 20,
              ),
              child: Text(
                count > 9 ? '9+' : count.toString(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
 
/// One entry in the notification bell's dropdown — either an incoming
/// pending request awaiting the viewer's response, or an outgoing request
/// the viewer sent that was just accepted or rejected (not yet seen).
class _BellNotificationItem {
  /// Null for 'doubles_linked' items (they come from a match, and "seen" is
  /// stored on the phone, not on a Firestore doc).
  final DocumentReference? requestRef;
  final String type; // 'incoming_pending' | 'accepted' | 'rejected' | 'doubles_linked' | 'linked_confirm' | 'linked_rejected' | ...
  final String? matchId;
  final String otherName;
  final Timestamp? timestamp;

  const _BellNotificationItem({
    this.requestRef,
    this.matchId,
    required this.type,
    required this.otherName,
    required this.timestamp,
  });
}

const weekOrder = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
 
class HomeScreen extends StatefulWidget {
  final User currentUser;
  final Map<String, dynamic> userData;
 
  const HomeScreen({
    super.key,
    required this.currentUser,
    required this.userData,
  });
 
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
 
class _HomeScreenState extends State<HomeScreen> {
  int? outgoingOverrideCount;
  final GlobalKey _bellKey = GlobalKey();

  // Doubles matches someone else logged with me linked (bell notification).
  // "Seen" ids live in SharedPreferences (per uid) — no Firestore changes.
  static const int _linkedWindowDays = 7;
  Set<String> _seenLinked = {};
  late final Stream<QuerySnapshot> _linkedStream;
  late final Stream<QuerySnapshot> _cancelledStream;
  // Linked singles matches awaiting confirmation (recipient) / rejected (sender).
  late final Stream<QuerySnapshot> _awaitingStream;
  late final Stream<QuerySnapshot> _rejectedStream;
  final GlobalKey _profileCardKey = GlobalKey();
  OverlayEntry? _tipEntry;

  // ── App tour (Batch E) ──
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _logTileKey = GlobalKey();
  final GlobalKey _findTileKey = GlobalKey();
  final GlobalKey _requestsTileKey = GlobalKey();
  final GlobalKey _scheduledTileKey = GlobalKey();
  final GlobalKey _activityTileKey = GlobalKey();
  final GlobalKey _rankingTileKey = GlobalKey();
  final GlobalKey _menuKey = GlobalKey();
  OverlayEntry? _tourEntry;

  String get _tourSeenKey => 'app_tour_seen_${widget.currentUser.uid}';

  /// Accounts created in the last 2 days count as new (existing users only
  /// get the replay option in the ⋮ menu).
  bool get _isNewUser {
    final created = widget.userData['createdAt'];
    if (created is! Timestamp) return false;
    return DateTime.now().difference(created.toDate()).inHours < 48;
  }

  /// Auto-starts the tour once for new users; everyone else keeps the older
  /// one-time profile-card tip.
  Future<void> _startupOverlays() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_tourSeenKey) != true && _isNewUser) {
      await Future.delayed(const Duration(milliseconds: 900));
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
      _startTour();
      return;
    }
    await _maybeShowProfileCardTip();
  }

  void _startTour() {
    if (_tourEntry != null || !mounted) return;
    _dismissTip();
    final loc = AppLocalizations.of(context)!;
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
    final steps = [
      AppTourStep(
        icon: Icons.waving_hand_outlined,
        title: loc.tourWelcomeTitle,
        body: loc.tourWelcomeBody,
      ),
      AppTourStep(
        targetKey: _profileCardKey,
        icon: Icons.person_outline,
        title: loc.tourProfileTitle,
        body: loc.tourProfileBody,
      ),
      AppTourStep(
        targetKey: _logTileKey,
        icon: Icons.assignment,
        title: loc.tourLogTitle,
        body: loc.tourLogBody,
      ),
      AppTourStep(
        targetKey: _findTileKey,
        icon: Icons.sports_tennis,
        title: loc.tourFindTitle,
        body: loc.tourFindBody,
      ),
      AppTourStep(
        targetKey: _requestsTileKey,
        extraKeys: [_bellKey],
        icon: Icons.swap_horiz,
        title: loc.tourRequestsTitle,
        body: loc.tourRequestsBody,
      ),
      AppTourStep(
        targetKey: _scheduledTileKey,
        icon: Icons.calendar_today,
        title: loc.tourScheduledTitle,
        body: loc.tourScheduledBody,
      ),
      AppTourStep(
        targetKey: _activityTileKey,
        icon: Icons.insights,
        title: loc.tourActivityTitle,
        body: loc.tourActivityBody,
      ),
      AppTourStep(
        targetKey: _rankingTileKey,
        icon: Icons.emoji_events,
        title: loc.tourRankingTitle,
        body: loc.tourRankingBody,
      ),
      AppTourStep(
        targetKey: _menuKey,
        icon: Icons.more_vert,
        title: loc.tourMenuTitle,
        body: loc.tourMenuBody,
      ),
      AppTourStep(
        icon: Icons.emoji_events_outlined,
        title: loc.tourFinalTitle,
        body: loc.tourFinalBody,
        primaryLabel: loc.tourFinalButton,
      ),
    ];
    _tourEntry = showAppTour(
      context,
      steps: steps,
      onClosed: (completed) {
        _tourEntry = null;
        SharedPreferences.getInstance().then((p) {
          p.setBool(_tourSeenKey, true);
          p.setBool(_tipSeenKey, true);
        });
        // Finishing (or skipping) just closes the tour and leaves the user on
        // Home — landing a brand-new user on an empty Find Players list in a
        // city with few players would be a bad first impression.
      },
    );
  }

  /// Tapping the profile card opens Edit Profile (level, availability, etc.).
  void _openEditProfile() {
    _dismissTip();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfileScreen(userData: widget.userData),
      ),
    );
  }

  String get _tipSeenKey => 'profile_card_tip_seen_${widget.currentUser.uid}';

  void _dismissTip() {
    final entry = _tipEntry;
    if (entry == null) return;
    entry.remove();
    _tipEntry = null;
    SharedPreferences.getInstance().then((p) => p.setBool(_tipSeenKey, true));
  }

  /// One-time spotlight on the profile card: it now holds the level and
  /// availability that used to be selectors on Home. Shown once per user
  /// (phone-local flag), including existing users after this update.
  Future<void> _maybeShowProfileCardTip() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_tipSeenKey) == true) return;
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted || _tipEntry != null) return;
    if (ModalRoute.of(context)?.isCurrent != true) return;
    final box = _profileCardKey.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.attached) return;
    final rect = box.localToGlobal(Offset.zero) & box.size;
    final loc = AppLocalizations.of(context)!;

    _tipEntry = OverlayEntry(
      builder: (ctx) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _dismissTip,
              child: CustomPaint(painter: _SpotlightPainter(rect)),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            top: rect.bottom + 14,
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.edit_outlined, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            loc.profileCardTipTitle,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      loc.profileCardTipBody,
                      style: TextStyle(color: Colors.grey[800]),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: _dismissTip,
                        child: Text(loc.profileCardTipGotIt),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
    Overlay.of(context, rootOverlay: true).insert(_tipEntry!);
  }

  String get _seenLinkedKey => 'seen_doubles_linked_${widget.currentUser.uid}';

  @override
  void initState() {
    super.initState();
    _linkedStream = FirebaseFirestore.instance
        .collection('matches')
        .where('players', arrayContains: widget.currentUser.uid)
        .where('status', isEqualTo: 'completed')
        .snapshots();
    // Matches the server auto-cancelled for inactivity (bell notice).
    _cancelledStream = FirebaseFirestore.instance
        .collection('matches')
        .where('players', arrayContains: widget.currentUser.uid)
        .where('status', isEqualTo: 'cancelled')
        .snapshots();
    _awaitingStream = FirebaseFirestore.instance
        .collection('matches')
        .where('players', arrayContains: widget.currentUser.uid)
        .where('status', isEqualTo: 'awaiting_confirmation')
        .snapshots();
    _rejectedStream = FirebaseFirestore.instance
        .collection('matches')
        .where('players', arrayContains: widget.currentUser.uid)
        .where('status', isEqualTo: 'rejected')
        .snapshots();
    _loadSeenLinked();
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _startupOverlays());
  }

  @override
  void dispose() {
    _tipEntry?.remove();
    _tipEntry = null;
    _tourEntry?.remove();
    _tourEntry = null;
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadSeenLinked() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_seenLinkedKey) ?? const <String>[];
    if (!mounted) return;
    setState(() => _seenLinked = list.toSet());
  }

  Future<void> _markLinkedSeen(String matchId) async {
    final prefs = await SharedPreferences.getInstance();
    final next = {..._seenLinked, matchId};
    await prefs.setStringList(_seenLinkedKey, next.toList());
    if (!mounted) return;
    setState(() => _seenLinked = next);
  }

  /// Matches auto-cancelled for inactivity in the last week that I haven't
  /// dismissed from the bell (silent backlog cancellations are skipped).
  List<QueryDocumentSnapshot> _unseenCancelledDocs(QuerySnapshot? snap) {
    if (snap == null) return const [];
    final cutoff =
        DateTime.now().subtract(const Duration(days: _linkedWindowDays));
    return snap.docs.where((d) {
      final m = d.data() as Map<String, dynamic>;
      if (m['cancelReason'] != 'inactivity') return false;
      if (m['cancelSilent'] == true) return false;
      if (_seenLinked.contains(d.id)) return false;
      final ts = m['cancelledAt'] as Timestamp?;
      return ts != null && ts.toDate().isAfter(cutoff);
    }).toList();
  }

  /// Linked singles matches another player logged against me that still
  /// wait for my confirmation (clears itself once I answer or it auto-confirms).
  List<QueryDocumentSnapshot> _awaitingForMeDocs(QuerySnapshot? snap) {
    if (snap == null) return const [];
    final me = widget.currentUser.uid;
    return snap.docs.where((d) {
      final m = d.data() as Map<String, dynamic>;
      return m['player2Uid'] == me && m['createdBy'] != me;
    }).toList();
  }

  /// Linked singles matches I sent that the opponent rejected (last week,
  /// not yet dismissed — seen ids are phone-local, same set as doubles).
  List<QueryDocumentSnapshot> _unseenRejectedDocs(QuerySnapshot? snap) {
    if (snap == null) return const [];
    final me = widget.currentUser.uid;
    final cutoff =
        DateTime.now().subtract(const Duration(days: _linkedWindowDays));
    return snap.docs.where((d) {
      final m = d.data() as Map<String, dynamic>;
      if (m['createdBy'] != me) return false;
      if (_seenLinked.contains(d.id)) return false;
      final ts = m['respondedAt'] as Timestamp?;
      return ts != null && ts.toDate().isAfter(cutoff);
    }).toList();
  }

  /// Regular matches where the other player asked to delete the match and I
  /// haven't opened it yet. No local "seen" set needed: match_details_screen
  /// adds me to `deletionRequest.seenBy` when I open it, which clears this.
  List<QueryDocumentSnapshot> _pendingDeletionDocs(QuerySnapshot? snap) {
    if (snap == null) return const [];
    final me = widget.currentUser.uid;
    return snap.docs.where((d) {
      final m = d.data() as Map<String, dynamic>;
      if ((m['type'] as String? ?? 'regular') != 'regular') return false;
      final dr = m['deletionRequest'] as Map<String, dynamic>?;
      if (dr == null || dr['status'] != 'pending') return false;
      if (dr['requestedBy'] == me) return false;
      return !((dr['seenBy'] as List?) ?? const []).contains(me);
    }).toList();
  }

  /// Doubles matches created by someone else, with me in `players`, from the
  /// last week, that I haven't opened from the bell yet.
  List<QueryDocumentSnapshot> _unseenLinkedDocs(QuerySnapshot? snap) {
    if (snap == null) return const [];
    final me = widget.currentUser.uid;
    final cutoff =
        DateTime.now().subtract(const Duration(days: _linkedWindowDays));
    return snap.docs.where((d) {
      final m = d.data() as Map<String, dynamic>;
      if (m['type'] != 'doubles_guest') return false;
      if (m['createdBy'] == me) return false;
      if (_seenLinked.contains(d.id)) return false;
      final ts = (m['completedAt'] ?? m['createdAt']) as Timestamp?;
      return ts != null && ts.toDate().isAfter(cutoff);
    }).toList();
  }
 
  String translateLevel(String level, AppLocalizations loc) {
    switch (level) {
      case 'Beginner': return loc.levelBeginner;
      case 'Intermediate': return loc.levelIntermediate;
      case 'Advanced': return loc.levelAdvanced;
      default: return level;
    }
  }
 
  String translateDay(String day, AppLocalizations loc) {
    switch (day) {
      case 'Mon': return loc.mon;
      case 'Tue': return loc.tue;
      case 'Wed': return loc.wed;
      case 'Thu': return loc.thu;
      case 'Fri': return loc.fri;
      case 'Sat': return loc.sat;
      case 'Sun': return loc.sun;
      default: return day;
    }
  }
 
  List<String> normalizeDays(List rawDays) {
    final map = {
      'Mon': 'Mon', 'Tue': 'Tue', 'Wed': 'Wed',
      'Thu': 'Thu', 'Fri': 'Fri', 'Sat': 'Sat', 'Sun': 'Sun',
      'Lun': 'Mon', 'Mar': 'Tue', 'Mié': 'Wed',
      'Jue': 'Thu', 'Vie': 'Fri', 'Sáb': 'Sat', 'Dom': 'Sun',
    };
    return rawDays
        .map<String>((day) => map[day.toString()] ?? day.toString())
        .toSet()
        .toList();
  }
 
  Widget buildProfileCard(AppLocalizations loc) {
    // Prefer the Firestore name (what Edit Profile saves); the Firebase Auth
    // displayName is just the Google account name and never updates.
    final String firestoreName =
        (widget.userData['name'] as String?)?.trim() ?? '';
    final String name = firestoreName.isNotEmpty
        ? firestoreName
        : (widget.currentUser.displayName ?? 'Player');
    final String rawLevel = widget.userData['tennisLevel'] ?? '';
    final String level = SkillLevel.displayFromUserData(loc, widget.userData) ??
        (rawLevel.isEmpty ? loc.notSet : translateLevel(rawLevel, loc));

    final List availabilityRaw =
        normalizeDays(widget.userData['availability'] ?? []);
 
    final List<String> sortedAvailability =
        List<String>.from(availabilityRaw)
          ..sort((a, b) =>
              weekOrder.indexOf(a).compareTo(weekOrder.indexOf(b)));
 
    // Use theme playerCardColor for the gradient
    final cardColor = context.read<ThemeNotifier>().current.playerCardColor;
    final cardColorLight = Color.lerp(cardColor, Colors.white, 0.3) ?? cardColor;
 
    return GestureDetector(
      onTap: _openEditProfile,
      child: Container(
      key: _profileCardKey,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [cardColor, cardColorLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Tappable profile photo with camera overlay
          GestureDetector(
            onTap: () => _pickAndUploadPhoto(context, loc),
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 29,
                    backgroundImage:
                        !ProfilePhotoService.isMissing(
                                widget.userData['photoUrl'])
                            ? NetworkImage(widget.userData['photoUrl'])
                            : null,
                    child: ProfilePhotoService.isMissing(
                            widget.userData['photoUrl'])
                        ? const Icon(Icons.person, size: 30)
                        : null,
                  ),
                ),
                // Camera icon badge
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.camera_alt,
                      size: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: spaceM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: spaceS),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '🎾 $level',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(height: spaceS),
                if (sortedAvailability.isEmpty)
                  Text(
                    loc.profileCardSetAvailability,
                    style: const TextStyle(
                        color: Colors.white70, fontSize: 12),
                  ),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: sortedAvailability.map((day) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        translateDay(day, loc),
                        style: const TextStyle(
                            color: Colors.white, fontSize: 12),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          // Hint that the whole card opens Edit Profile.
          const SizedBox(width: 8),
          const Icon(Icons.edit_outlined, color: Colors.white70, size: 20),
        ],
      ),
    ),
    );
  }
 
  Future<void> updateTennisLevel(String level) async {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(widget.currentUser.uid)
        .update({'tennisLevel': level});
  }
 
  Future<void> updateAvailability(List<String> days) async {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(widget.currentUser.uid)
        .update({'availability': days});
  }
 
  Future<void> openFeedbackForm(BuildContext context) async {
    final url = Uri.parse(
        'https://docs.google.com/forms/d/e/1FAIpQLScGcT2eC2znik4ndofkiExqAN1k7LL_A3eOOQfjeCkl-5RO-A/viewform');
    final messenger = ScaffoldMessenger.of(context);
    final loc = AppLocalizations.of(context)!;
 
    final success =
        await launchUrl(url, mode: LaunchMode.externalApplication);
 
    if (!success) {
      messenger.showSnackBar(
        SnackBar(content: Text(loc.failedToOpenFeedbackForm)),
      );
    }
  }
 
  Future<void> _pickAndUploadPhoto(
      BuildContext context, AppLocalizations loc) async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,       // compress to reduce upload size
      maxWidth: 1024,         // 1024px so the full-screen photo viewer is sharp
      maxHeight: 1024,
    );
 
    if (image == null) return; // user cancelled
 
    final uid = widget.currentUser.uid;
 
    // Show uploading indicator
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const SizedBox(
                width: 20, height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Text(loc.uploadingPhoto),
            ],
          ),
          duration: const Duration(seconds: 10),
        ),
      );
    }
 
    try {
      // Upload to Firebase Storage
      final ref = FirebaseStorage.instance
          .ref()
          .child('profile_photos')
          .child('$uid.jpg');
 
      await ref.putFile(
        File(image.path),
        SettableMetadata(contentType: 'image/jpeg'),
      );
 
      final downloadUrl = await ref.getDownloadURL();
 
      // Update Firestore user document
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .update({'photoUrl': downloadUrl});
 
      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(loc.photoUpdated),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      debugPrint('❌ Photo upload error: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(loc.photoUploadError),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
 
  /// Bottom-sheet chooser opened by the combined "Log Match" Home tile
  /// (replaces the previous separate Singles/Doubles tiles — see CLAUDE.md).
  /// Both options push the same unchanged screens/snackbars the old tiles
  /// did; only the extra tap to pick one is new.
  void _showLogMatchChooser(BuildContext context, AppLocalizations loc) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
                child: Text(
                  loc.logMatchChooserTitle,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: Text(loc.logMatchCard),
                onTap: () async {
                  Navigator.pop(sheetContext);
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LogGuestMatchScreen(),
                    ),
                  );
                  if (result == true && mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(loc.guestMatchSaved)),
                    );
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.group_outlined),
                title: Text(loc.logDoubles),
                onTap: () async {
                  Navigator.pop(sheetContext);
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LogDoublesMatchScreen(),
                    ),
                  );
                  if (result == true && mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(loc.doublesMatchSaved)),
                    );
                  }
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  /// Bottom-sheet chooser opened by the combined "My Activity" Home tile
  /// (replaces the previous separate Match History/My Stats tiles — see
  /// CLAUDE.md). Both options push the same unchanged screens as before;
  /// only the extra tap to pick one is new. Mirrors
  /// _showLogMatchChooser()'s structure.
  void _showMyActivityChooser(BuildContext context, AppLocalizations loc) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
                child: Text(
                  loc.myActivityChooserTitle,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.history),
                title: Text(loc.matchHistory),
                onTap: () {
                  Navigator.pop(sheetContext);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MatchHistoryScreen(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.bar_chart),
                title: Text(loc.myStats),
                onTap: () {
                  Navigator.pop(sheetContext);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PlayerStatisticsScreen(
                        userId: widget.currentUser.uid,
                      ),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.emoji_events_outlined),
                title: Text(loc.achievementsTitle),
                onTap: () {
                  Navigator.pop(sheetContext);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AchievementsScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  void _showThemeSelector(BuildContext context) {
    final themeNotifier = context.read<ThemeNotifier>();
    final loc = AppLocalizations.of(context)!;
 
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return ChangeNotifierProvider.value(
          value: themeNotifier,
          child: Consumer<ThemeNotifier>(
            builder: (context, notifier, _) {
              final loc2 = AppLocalizations.of(context)!;
              return Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loc.themeSelector,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...allThemes.map((theme) {
                      final isSelected = notifier.current.code == theme.code;
 
                      // Resolve localized name from ARB key
                      final localizedLabel = switch (theme.labelKey) {
                        'themeDefault'    => loc2.themeDefault,
                        'themeClay'       => loc2.themeClay,
                        'themeGrass'      => loc2.themeGrass,
                        'themeHardCourt1' => loc2.themeHardCourt1,
                        'themeHardCourt2' => loc2.themeHardCourt2,
                        _                 => theme.label,
                      };
 
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: theme.playerCardColor,
                            shape: BoxShape.circle,
                            border: isSelected
                                ? Border.all(
                                    color: Colors.black26, width: 2)
                                : null,
                          ),
                        ),
                        title: Text(
                          localizedLabel,
                          style: TextStyle(
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                        trailing: isSelected
                            ? Icon(Icons.check_circle,
                                color: theme.playerCardColor)
                            : null,
                        onTap: () async {
                          await notifier.setTheme(theme);
                          if (context.mounted) Navigator.pop(context);
                        },
                      );
                    }),
                    const SizedBox(height: 8),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
 
  Future<void> signOut(BuildContext context) async {
    final loc = AppLocalizations.of(context)!;
    await FirebaseAuth.instance.signOut();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(loc.loggedOutSuccessfully)),
    );
  }
 
  /// The bell icon itself, badge count live via three merged streams
  /// (incoming pending requests + unseen outgoing accept/reject outcomes).
  /// Nested StreamBuilders, same "merge multiple live sources client-side"
  /// pattern used elsewhere (e.g. available_players_screen.dart's incoming
  /// pending request flag) since Firestore can't union dissimilar queries.
  Widget _buildNotificationBell(AppLocalizations loc) {
    final uid = widget.currentUser.uid;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('match_requests')
          .where('toUid', isEqualTo: uid)
          .where('status', isEqualTo: 'pending')
          .snapshots(),
      builder: (context, incomingSnap) {
        // Filtered client-side, not via a Firestore `where` clause: existing
        // pending requests created before this field existed have no
        // `seenByRecipient` at all, and a Firestore equality filter on
        // `== false` would silently exclude docs missing the field
        // entirely, hiding them from the badge forever.
        final incomingCount = incomingSnap.data?.docs
                .where((d) =>
                    (d.data() as Map<String, dynamic>)['seenByRecipient'] !=
                    true)
                .length ??
            0;
        return StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('match_requests')
              .where('fromUid', isEqualTo: uid)
              .where('status', isEqualTo: 'accepted')
              .where('seenBySender', isEqualTo: false)
              .snapshots(),
          builder: (context, acceptedSnap) {
            final acceptedCount = acceptedSnap.data?.docs.length ?? 0;
            return StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('match_requests')
                  .where('fromUid', isEqualTo: uid)
                  .where('status', isEqualTo: 'rejected')
                  .where('seenBySender', isEqualTo: false)
                  .snapshots(),
              builder: (context, rejectedSnap) {
                final rejectedCount = rejectedSnap.data?.docs.length ?? 0;
                return StreamBuilder<QuerySnapshot>(
                  stream: _linkedStream,
                  builder: (context, linkedSnap) {
                    final linkedCount =
                        _unseenLinkedDocs(linkedSnap.data).length +
                            _pendingDeletionDocs(linkedSnap.data).length;
                    return StreamBuilder<QuerySnapshot>(
                      stream: _cancelledStream,
                      builder: (context, cancelledSnap) {
                        final cancelledCount =
                            _unseenCancelledDocs(cancelledSnap.data).length;
                        return StreamBuilder<QuerySnapshot>(
                          stream: _awaitingStream,
                          builder: (context, awaitingSnap) {
                            return StreamBuilder<QuerySnapshot>(
                              stream: _rejectedStream,
                              builder: (context, linkedRejSnap) {
                                final total = incomingCount +
                                    acceptedCount +
                                    rejectedCount +
                                    linkedCount +
                                    cancelledCount +
                                    _awaitingForMeDocs(awaitingSnap.data)
                                        .length +
                                    _unseenRejectedDocs(linkedRejSnap.data)
                                        .length;
                                return NotificationBadge(
                                  count: total,
                                  child: IconButton(
                                    key: _bellKey,
                                    icon: const Icon(
                                        Icons.notifications_outlined),
                                    tooltip: loc.notificationsTooltip,
                                    onPressed: () =>
                                        _showNotificationsDropdown(loc),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  /// Fetches the dropdown's contents fresh each time the bell is tapped
  /// (not a live stream while open — the badge above is what stays live).
  /// Resolves each request's other-party name with a per-doc `users` read,
  /// same approach incoming_requests_screen.dart already uses per row.
  Future<List<_BellNotificationItem>> _fetchBellNotifications(
      String uid) async {
    final firestore = FirebaseFirestore.instance;
    final results = <_BellNotificationItem>[];

    Future<void> addFrom(
      QuerySnapshot snap,
      String type,
      String Function(Map<String, dynamic>) otherUidOf,
      String Function(Map<String, dynamic>) timestampFieldOf,
    ) async {
      for (final doc in snap.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final otherUid = otherUidOf(data);
        if (otherUid.isEmpty) continue;
        final userSnap = await firestore.collection('users').doc(otherUid).get();
        final name = (userSnap.data()?['name'] as String?) ?? '';
        results.add(_BellNotificationItem(
          requestRef: doc.reference,
          type: type,
          otherName: name,
          timestamp: data[timestampFieldOf(data)] as Timestamp?,
        ));
      }
    }

    final incomingSnap = await firestore
        .collection('match_requests')
        .where('toUid', isEqualTo: uid)
        .where('status', isEqualTo: 'pending')
        .orderBy('createdAt', descending: true)
        .get();
    await addFrom(
      incomingSnap,
      'incoming_pending',
      (data) => data['fromUid'] as String? ?? '',
      (_) => 'createdAt',
    );

    // Mark whatever's currently shown as seen, so the badge clears now that
    // the user has viewed it in the dropdown — the item itself stays in the
    // list below (still pending, still worth seeing again), only the badge
    // count reacts to this flag (see _buildNotificationBell).
    final unseenIncoming = incomingSnap.docs.where(
        (d) => (d.data() as Map<String, dynamic>)['seenByRecipient'] != true);
    if (unseenIncoming.isNotEmpty) {
      final seenBatch = firestore.batch();
      for (final doc in unseenIncoming) {
        seenBatch.update(doc.reference, {'seenByRecipient': true});
      }
      await seenBatch.commit();
    }

    final acceptedSnap = await firestore
        .collection('match_requests')
        .where('fromUid', isEqualTo: uid)
        .where('status', isEqualTo: 'accepted')
        .where('seenBySender', isEqualTo: false)
        .get();
    await addFrom(
      acceptedSnap,
      'accepted',
      (data) => data['toUid'] as String? ?? '',
      (_) => 'respondedAt',
    );

    final rejectedSnap = await firestore
        .collection('match_requests')
        .where('fromUid', isEqualTo: uid)
        .where('status', isEqualTo: 'rejected')
        .where('seenBySender', isEqualTo: false)
        .get();
    await addFrom(
      rejectedSnap,
      'rejected',
      (data) => data['toUid'] as String? ?? '',
      (_) => 'respondedAt',
    );

    // Doubles matches I was linked into by someone else (unseen, last week).
    final linkedSnap = await firestore
        .collection('matches')
        .where('players', arrayContains: uid)
        .where('status', isEqualTo: 'completed')
        .get();
    for (final doc in _unseenLinkedDocs(linkedSnap)) {
      final data = doc.data() as Map<String, dynamic>;
      final creatorUid = data['createdBy'] as String? ?? '';
      String name = '';
      if (creatorUid.isNotEmpty) {
        final u = await firestore.collection('users').doc(creatorUid).get();
        name = (u.data()?['name'] as String?) ?? '';
      }
      if (name.isEmpty) {
        name = ((data['team1'] as Map?)?['player1'] as String?) ?? '';
      }
      results.add(_BellNotificationItem(
        matchId: doc.id,
        type: 'doubles_linked',
        otherName: name,
        timestamp: (data['completedAt'] ?? data['createdAt']) as Timestamp?,
      ));
    }

    // Other player asked to delete a completed match (pending, unseen).
    for (final doc in _pendingDeletionDocs(linkedSnap)) {
      final data = doc.data() as Map<String, dynamic>;
      final dr = data['deletionRequest'] as Map<String, dynamic>;
      final requesterUid = dr['requestedBy'] as String? ?? '';
      String name = '';
      if (requesterUid.isNotEmpty) {
        final u = await firestore.collection('users').doc(requesterUid).get();
        name = (u.data()?['name'] as String?) ?? '';
      }
      results.add(_BellNotificationItem(
        matchId: doc.id,
        type: 'deletion_request',
        otherName: name,
        timestamp: (dr['createdAt'] ?? data['completedAt']) as Timestamp?,
      ));
    }

    // Matches the server auto-cancelled for inactivity.
    final cancelledSnap = await firestore
        .collection('matches')
        .where('players', arrayContains: uid)
        .where('status', isEqualTo: 'cancelled')
        .get();
    for (final doc in _unseenCancelledDocs(cancelledSnap)) {
      final data = doc.data() as Map<String, dynamic>;
      final players = List<String>.from(data['players'] ?? []);
      final otherUid = players.firstWhere((u) => u != uid, orElse: () => '');
      String name = '';
      if (otherUid.isNotEmpty) {
        final u = await firestore.collection('users').doc(otherUid).get();
        name = (u.data()?['name'] as String?) ?? '';
      }
      results.add(_BellNotificationItem(
        matchId: doc.id,
        type: 'match_auto_cancelled',
        otherName: name,
        timestamp: data['cancelledAt'] as Timestamp?,
      ));
    }

    // Linked singles matches: waiting for my confirmation, and ones I sent
    // that were rejected.
    final awaitingSnap = await firestore
        .collection('matches')
        .where('players', arrayContains: uid)
        .where('status', isEqualTo: 'awaiting_confirmation')
        .get();
    for (final doc in _awaitingForMeDocs(awaitingSnap)) {
      final data = doc.data() as Map<String, dynamic>;
      final senderUid = data['createdBy'] as String? ?? '';
      String name = '';
      if (senderUid.isNotEmpty) {
        final u = await firestore.collection('users').doc(senderUid).get();
        name = (u.data()?['name'] as String?) ?? '';
      }
      results.add(_BellNotificationItem(
        matchId: doc.id,
        type: 'linked_confirm',
        otherName: name,
        timestamp: data['submittedAt'] as Timestamp?,
      ));
    }

    final rejectedLinkedSnap = await firestore
        .collection('matches')
        .where('players', arrayContains: uid)
        .where('status', isEqualTo: 'rejected')
        .get();
    for (final doc in _unseenRejectedDocs(rejectedLinkedSnap)) {
      final data = doc.data() as Map<String, dynamic>;
      final oppUid = data['player2Uid'] as String? ?? '';
      String name = '';
      if (oppUid.isNotEmpty) {
        final u = await firestore.collection('users').doc(oppUid).get();
        name = (u.data()?['name'] as String?) ?? '';
      }
      results.add(_BellNotificationItem(
        matchId: doc.id,
        type: 'linked_rejected',
        otherName: name,
        timestamp: data['respondedAt'] as Timestamp?,
      ));
    }

    results.sort((a, b) {
      final at = a.timestamp?.millisecondsSinceEpoch ?? 0;
      final bt = b.timestamp?.millisecondsSinceEpoch ?? 0;
      return bt.compareTo(at); // newest first
    });

    return results;
  }

  /// HH:mm, same manual padLeft approach match_chat_screen.dart already
  /// uses for message timestamps — no new date-formatting dependency.
  String _formatNotificationTime(Timestamp? ts) {
    if (ts == null) return '';
    final dt = ts.toDate();
    final hour = dt.hour.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  Widget _buildNotificationTile(_BellNotificationItem item, AppLocalizations loc) {
    IconData icon;
    Color color;
    String text;
    switch (item.type) {
      case 'accepted':
        icon = Icons.check_circle;
        color = Colors.green;
        text = loc.notificationRequestAccepted(item.otherName);
        break;
      case 'match_auto_cancelled':
        icon = Icons.event_busy;
        color = Colors.orange;
        text = loc.staleAutoCancelNotice(formatNameDisplay(item.otherName));
        break;
      case 'deletion_request':
        icon = Icons.delete_outline;
        color = Colors.red;
        text = loc.notificationDeletionRequest(formatNameDisplay(item.otherName));
        break;
      case 'linked_confirm':
        icon = Icons.how_to_reg;
        color = Colors.blue;
        text = loc.notificationLinkedConfirm(formatNameDisplay(item.otherName));
        break;
      case 'linked_rejected':
        icon = Icons.cancel;
        color = Colors.red;
        text = loc.notificationLinkedRejected(formatNameDisplay(item.otherName));
        break;
      case 'doubles_linked':
        icon = Icons.sports_tennis;
        color = Colors.green;
        text = loc.notificationDoublesLinked(formatNameDisplay(item.otherName));
        break;
      case 'rejected':
        icon = Icons.cancel;
        color = Colors.red;
        text = loc.notificationRequestRejected(item.otherName);
        break;
      default:
        icon = Icons.mail;
        color = Colors.blue;
        text = loc.notificationIncomingRequest(item.otherName);
    }
    final timeText = _formatNotificationTime(item.timestamp);
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(text, style: const TextStyle(fontSize: 13)),
              if (timeText.isNotEmpty)
                Text(
                  timeText,
                  style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                ),
            ],
          ),
        ),
      ],
    );
  }

  /// Opens the Match Details screen for a completed regular match (same
  /// arguments match_history_screen.dart builds), used by deletion-request
  /// bell items so the user lands where they can accept/reject.
  Future<void> _openMatchDetailsFromBell(String? matchId) async {
    if (matchId == null) return;
    final me = widget.currentUser.uid;
    final doc = await FirebaseFirestore.instance
        .collection('matches')
        .doc(matchId)
        .get();
    final match = doc.data();
    if (match == null || !mounted) return;

    final List players = match['players'] ?? [];
    final playerNames = (match['playerNames'] as Map?) ?? {};
    final opponentUid = players.firstWhere((u) => u != me, orElse: () => '');
    final opponentName =
        formatNameDisplay((playerNames[opponentUid] ?? '').toString());
    final myName = formatNameDisplay(
        (playerNames[me] ?? widget.userData['name'] ?? '').toString());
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

    Navigator.push(
      context,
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

  /// Incoming pending -> Incoming Requests screen. Accepted -> marks seen
  /// then opens My Scheduled Matches. Rejected -> marks seen and dismisses
  /// only, since there's no natural destination screen for it.
  Future<void> _handleNotificationTap(_BellNotificationItem item) async {
    if (item.type == 'incoming_pending') {
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const IncomingRequestsScreen()),
      );
      return;
    }

    if (item.type == 'match_auto_cancelled') {
      // Nothing to open (the match is cancelled): just dismiss the notice.
      if (item.matchId != null) await _markLinkedSeen(item.matchId!);
      return;
    }

    if (item.type == 'deletion_request') {
      await _openMatchDetailsFromBell(item.matchId);
      return;
    }

    if (item.type == 'linked_confirm') {
      if (item.matchId == null || !mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => LinkedMatchConfirmScreen(matchId: item.matchId!),
        ),
      );
      return;
    }

    if (item.type == 'linked_rejected') {
      // Nothing to open: just dismiss the notice.
      if (item.matchId != null) await _markLinkedSeen(item.matchId!);
      return;
    }

    if (item.type == 'doubles_linked') {
      if (item.matchId != null) await _markLinkedSeen(item.matchId!);
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const MatchHistoryScreen()),
      );
      return;
    }

    await item.requestRef!.update({'seenBySender': true});

    if (item.type == 'accepted') {
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MyMatchesScreen(currentUser: widget.currentUser),
        ),
      );
    }
    // rejected: dismiss only — handled by marking seen above.
  }

  Future<void> _showNotificationsDropdown(AppLocalizations loc) async {
    final uid = widget.currentUser.uid;
    final items = await _fetchBellNotifications(uid);

    if (!mounted) return;

    final RenderBox button =
        _bellKey.currentContext!.findRenderObject() as RenderBox;
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    // Anchor on the icon's bottom-right corner only (a zero-size rect), not
    // its full bounds — using the icon's own top edge as the menu's top
    // made the dropdown open at the icon's vertical position (mid-app-bar),
    // overlapping the title next to it, instead of opening below the app
    // bar entirely.
    final buttonBottomRight =
        button.localToGlobal(button.size.bottomRight(Offset.zero), ancestor: overlay);
    final position = RelativeRect.fromRect(
      Rect.fromPoints(buttonBottomRight, buttonBottomRight),
      Offset.zero & overlay.size,
    );

    final selected = await showMenu<_BellNotificationItem?>(
      context: context,
      position: position,
      constraints: const BoxConstraints(minWidth: 280, maxWidth: 320),
      items: items.isEmpty
          ? [
              PopupMenuItem<_BellNotificationItem?>(
                enabled: false,
                child: Text(
                  loc.noNewNotifications,
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ),
            ]
          : items
              .map((item) => PopupMenuItem<_BellNotificationItem?>(
                    value: item,
                    child: _buildNotificationTile(item, loc),
                  ))
              .toList(),
    );

    if (selected == null) return;
    await _handleNotificationTap(selected);
  }

  Stream<int> getIncomingRequestsCount(String userId) {
    return FirebaseFirestore.instance
        .collection('match_requests')
        .where('toUid', isEqualTo: userId)
        .where('status', isEqualTo: 'pending')
        .snapshots()
        .map((s) => s.docs.length);
  }
 
  Stream<int> getNewMatchesCount(String userId) {
    return FirebaseFirestore.instance
        .collection('matches')
        .where('players', arrayContains: userId)
        .where('status', whereIn: ['pending', 'confirmed'])
        .snapshots()
        .map((snapshot) {
          int count = 0;
          for (var doc in snapshot.docs) {
            final data = doc.data();
            final notified =
                List<String>.from(data['notifiedPlayers'] ?? []);
            if (!notified.contains(userId)) count++;
          }
          return count;
        });
  }
 
  Stream<int> getOutgoingRequestsCount(String userId) {
    return FirebaseFirestore.instance
        .collection('match_requests')
        .where('fromUid', isEqualTo: userId)
        .where('status', isEqualTo: 'pending')
        .snapshots()
        .map((s) => s.docs.length);
  }
 
  Stream<int> getPendingDeletionRequestsCount(String userId) {
    return FirebaseFirestore.instance
        .collection('matches')
        .where('players', arrayContains: userId)
        .snapshots()
        .map((snapshot) {
          int count = 0;
          for (var doc in snapshot.docs) {
            final data = doc.data();
            final deletionRequest = data['deletionRequest'];
            if (deletionRequest == null) continue;
            final status = deletionRequest['status'];
            final isRequester =
                deletionRequest['requestedBy'] == userId;
            final seenBy =
                List<String>.from(deletionRequest['seenBy'] ?? []);
            final notSeen = !seenBy.contains(userId);
            if (status == 'pending' && !isRequester && notSeen) count++;
            if ((status == 'accepted' || status == 'rejected') &&
                isRequester &&
                notSeen) count++;
          }
          return count;
        });
  }
 
  @override
  Widget build(BuildContext context) {
    final String? tennisLevel = widget.userData['tennisLevel'];
    final List<dynamic> availabilityRaw =
        widget.userData['availability'] ?? [];
    final List<String> availability = normalizeDays(availabilityRaw);
    final loc = AppLocalizations.of(context)!;
 
    final dayMap = {
      'Mon': loc.monFull, 'Tue': loc.tueFull, 'Wed': loc.wedFull,
      'Thu': loc.thuFull, 'Fri': loc.friFull, 'Sat': loc.satFull,
      'Sun': loc.sunFull,
    };
 
    final levelMap = {
      'Beginner': loc.levelBeginner,
      'Intermediate': loc.levelIntermediate,
      'Advanced': loc.levelAdvanced,
    };
 
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.appTitle),
        actions: [
          // Notification bell — live count of pending incoming requests
          // plus unseen outgoing accept/reject outcomes, dropdown fetched
          // fresh each time it's opened (see _showNotificationsDropdown).
          _buildNotificationBell(loc),
          // Theme selector button
          IconButton(
            icon: const Icon(Icons.palette_outlined),
            tooltip: loc.themeSelector,
            onPressed: () => _showThemeSelector(context),
          ),
          // Overflow menu — My Profile / Send Feedback / Sign Out, all
          // moved here out of the grid / app bar (see CLAUDE.md):
          // lower-frequency, more "settings"-like than the daily-use
          // actions the grid now focuses on, leaving only 3 action
          // widgets in the app bar (bell, theme selector, this menu).
          // Same destinations/behavior as before, just reached from the
          // overflow menu instead of a dedicated icon.
          PopupMenuButton<String>(
            key: _menuKey,
            icon: const Icon(Icons.more_vert),
            tooltip: MaterialLocalizations.of(context).showMenuTooltip,
            onSelected: (value) async {
              switch (value) {
                case 'profile':
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MyProfileScreen(),
                    ),
                  );
                  break;
                case 'feedback':
                  openFeedbackForm(context);
                  break;
                case 'tour':
                  // Let the popup menu finish closing first.
                  Future.delayed(
                      const Duration(milliseconds: 250), _startTour);
                  break;
                case 'about':
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AboutScreen(),
                    ),
                  );
                  break;
                case 'logout':
                  final confirm = await showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text(loc.signOut),
                      content: Text(loc.signOutConfirmation),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: Text(loc.cancel),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: Text(loc.signOut),
                        ),
                      ],
                    ),
                  );
                  if (confirm == true && context.mounted) {
                    await signOut(context);
                  }
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'profile',
                child: ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: Text(loc.myProfile),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              PopupMenuItem(
                value: 'feedback',
                child: ListTile(
                  leading: const Icon(Icons.feedback_outlined),
                  title: Text(loc.sendFeedback),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              PopupMenuItem(
                value: 'tour',
                child: ListTile(
                  leading: const Icon(Icons.help_outline),
                  title: Text(loc.appTourMenu),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              PopupMenuItem(
                value: 'about',
                child: ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: Text(loc.aboutApp),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              PopupMenuItem(
                value: 'logout',
                child: ListTile(
                  leading: const Icon(Icons.logout),
                  title: Text(loc.signOut),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [

                buildProfileCard(loc),

                const SizedBox(height: spaceM),

                // Soft prompt to pick the new-style skill level (snoozes 3 days).
                SkillLevelPrompt(userData: widget.userData),

                // Reminder while there's no profile photo (snoozes 3 days).
                ProfilePhotoReminder(photoUrl: widget.userData['photoUrl']),

                // ── Recent Activity teaser — Idea 1, city activity feed ──
                const RecentActivityCard(),

                // ── Weekly streak + monthly goal strip (achievements) ──
                const SizedBox(height: 8),
                const AchievementsStrip(),
                const MonthlyRecapCard(),

                // Level + availability selectors moved into Edit Profile: the
                // profile card above is now tappable (see buildProfileCard).
                const SizedBox(height: spaceL),
 
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
 
                    // ── Log Match card — combines the former separate
                    // Singles/Doubles tiles into one, opening a lightweight
                    // bottom-sheet chooser first (see _showLogMatchChooser)
                    // rather than adding a new screen; part of decluttering
                    // the Home grid (see CLAUDE.md). Both destination
                    // screens/snackbars below are unchanged.
                    AspectRatio(
                      key: _logTileKey,
                      aspectRatio: 1,
                      child: HomeCard(
                        title: loc.logMatchTile,
                        icon: Icons.assignment,
                        onTap: () => _showLogMatchChooser(context, loc),
                      ),
                    ),

                    AspectRatio(
                      key: _findTileKey,
                      aspectRatio: 1,
                      child: HomeCard(
                        title: loc.findPlayers,
                        icon: Icons.sports_tennis,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AvailablePlayersScreen(),
                          ),
                        ),
                      ),
                    ),

                    // ── Match Requests card — combines the former
                    // separate Incoming/Outgoing tiles into one tile
                    // opening MatchRequestsScreen's tabbed view (see
                    // CLAUDE.md). The badge is the sum of both counts, so
                    // "something needs my attention" is still visible from
                    // the grid without opening either tab. Positioned
                    // right after Log Match per the grid reorder (see
                    // CLAUDE.md) — row 1 is now the two most action-driven
                    // tiles.
                    StreamBuilder<int>(
                      stream: getIncomingRequestsCount(
                          widget.currentUser.uid),
                      builder: (context, incomingSnapshot) {
                        final incomingCount = incomingSnapshot.data ?? 0;
                        return StreamBuilder<int>(
                          stream: getOutgoingRequestsCount(
                              widget.currentUser.uid),
                          builder: (context, outgoingSnapshot) {
                            final firestoreOutgoingCount =
                                outgoingSnapshot.data ?? 0;
                            if (outgoingOverrideCount != null &&
                                outgoingOverrideCount! > 0 &&
                                firestoreOutgoingCount >
                                    outgoingOverrideCount!) {
                              outgoingOverrideCount = null;
                            }
                            final displayOutgoingCount =
                                outgoingOverrideCount ??
                                    firestoreOutgoingCount;
                            return AspectRatio(
                              key: _requestsTileKey,
                              aspectRatio: 1,
                              child: NotificationBadge(
                                count: incomingCount + displayOutgoingCount,
                                child: HomeCard(
                                  title: loc.matchRequestsTile,
                                  icon: Icons.swap_horiz,
                                  onTap: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => MatchRequestsScreen(
                                          currentUser: widget.currentUser,
                                        ),
                                      ),
                                    );
                                    // Same "hide the badge now, let it
                                    // self-correct once Firestore's real
                                    // count changes" trick the old
                                    // standalone Outgoing tile used —
                                    // there's no per-item "seen" flag for
                                    // outgoing requests, unlike incoming.
                                    setState(() {
                                      outgoingOverrideCount = 0;
                                    });
                                  },
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),

                    StreamBuilder<int>(
                      stream: getNewMatchesCount(widget.currentUser.uid),
                      builder: (context, snapshot) {
                        final count = snapshot.data ?? 0;
                        return AspectRatio(
                          key: _scheduledTileKey,
                          aspectRatio: 1,
                          child: NotificationBadge(
                            count: count,
                            child: HomeCard(
                              title: loc.myMatches,
                              icon: Icons.calendar_today,
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => MyMatchesScreen(
                                      currentUser: widget.currentUser,
                                    ),
                                  ),
                                );
                                setState(() {});
                              },
                            ),
                          ),
                        );
                      },
                    ),

                    // ── My Activity card — combines the former separate
                    // Match History/My Stats tiles into one, opening a
                    // bottom-sheet chooser first (see
                    // _showMyActivityChooser), same pattern as the Log
                    // Match tile above (see CLAUDE.md). The badge (pending
                    // mutual-consent match-deletion requests) carries over
                    // unchanged from the old standalone Match History tile.
                    StreamBuilder<int>(
                      stream: getPendingDeletionRequestsCount(
                          widget.currentUser.uid),
                      builder: (context, snapshot) {
                        final count = snapshot.data ?? 0;
                        return AspectRatio(
                          key: _activityTileKey,
                          aspectRatio: 1,
                          child: NotificationBadge(
                            count: count,
                            child: HomeCard(
                              title: loc.myActivityTile,
                              icon: Icons.insights,
                              onTap: () =>
                                  _showMyActivityChooser(context, loc),
                            ),
                          ),
                        );
                      },
                    ),

                    // ── Ranking card — Phase 3, city-scoped Elo leaderboard ──
                    AspectRatio(
                      key: _rankingTileKey,
                      aspectRatio: 1,
                      child: HomeCard(
                        title: loc.rankingTitle,
                        icon: Icons.emoji_events,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const RankingScreen(),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Dark scrim with a rounded cut-out around [hole] (the profile card).
class _SpotlightPainter extends CustomPainter {
  final Rect hole;
  const _SpotlightPainter(this.hole);

  @override
  void paint(Canvas canvas, Size size) {
    final full = Path()..addRect(Offset.zero & size);
    final cut = Path()
      ..addRRect(RRect.fromRectAndRadius(
          hole.inflate(6), const Radius.circular(24)));
    canvas.drawPath(
      Path.combine(PathOperation.difference, full, cut),
      Paint()..color = Colors.black.withValues(alpha: 0.72),
    );
  }

  @override
  bool shouldRepaint(covariant _SpotlightPainter old) => old.hole != hole;
}
