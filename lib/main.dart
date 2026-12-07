import 'dart:async';
import 'dart:ui' show PlatformDispatcher;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform, kDebugMode;
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:tennismatch/gen_l10n/app_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'firebase_options.dart';
import 'package:provider/provider.dart';
import 'package:country_picker/country_picker.dart';
import 'screens/match_chat_screen.dart';
import 'screens/incoming_requests_screen.dart';
import 'services/theme_service.dart';
import 'services/apple_auth_service.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart'
    show SignInWithAppleButton, SignInWithAppleButtonStyle;
import 'screens/match_detail_screen.dart';
import 'screens/home_screen.dart';
import 'screens/match_history_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/linked_match_confirm_screen.dart';
import 'utils/open_match_details.dart';
import 'screens/complete_profile_screen.dart';
import 'widgets/rate_opponent_dialog.dart';
import 'widgets/app_update_gate.dart';


final GlobalKey<NavigatorState> navigatorKey =
    GlobalKey<NavigatorState>();

final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await FirebaseAppCheck.instance.activate(
    androidProvider: AndroidProvider.debug,
    // iOS: App Attest (DeviceCheck fallback) in release builds; the debug
    // provider in debug builds so the simulator/dev devices work.
    appleProvider: kDebugMode
        ? AppleProvider.debug
        : AppleProvider.appAttestWithDeviceCheckFallback,
  );

  // 🔔 Request notification permission (Android 13+)
  NotificationSettings settings =
      await FirebaseMessaging.instance.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );

  debugPrint("🔔 Permission status: ${settings.authorizationStatus}");

  // iOS only: show banners/sounds for pushes that arrive while the app is
  // open (iOS hides them by default).
  if (defaultTargetPlatform == TargetPlatform.iOS) {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  // Load saved theme before first frame
  final themeNotifier = ThemeNotifier();
  await themeNotifier.loadSavedTheme();

  runApp(
    ChangeNotifierProvider.value(
      value: themeNotifier,
      child: const MyApp(),
    ),
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeNotifier = context.watch<ThemeNotifier>();
    final tennisTheme = themeNotifier.current;

    return MaterialApp(
      scaffoldMessengerKey: rootScaffoldMessengerKey,
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,

      localizationsDelegates: const [
        AppLocalizations.delegate,
        CountryLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      supportedLocales: const [
        Locale('en'),
        Locale('es'),
      ],

      localeResolutionCallback: (locale, supportedLocales) {
        if (locale == null) return supportedLocales.first;

        for (var supportedLocale in supportedLocales) {
          if (supportedLocale.languageCode == locale.languageCode) {
            return supportedLocale;
          }
        }
        return supportedLocales.first;
      },

      navigatorKey: navigatorKey,

      // Forced-update check (Play immediate update / App Store redirect).
      builder: (context, child) =>
          AppUpdateGate(child: child ?? const SizedBox.shrink()),

      // Apply the selected tennis theme
      theme: tennisTheme.toThemeData().copyWith(
        cardTheme: CardThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 3,
          margin: const EdgeInsets.symmetric(vertical: 6),
        ),
      ),

      home: const AuthTest(),
    );
  }
}

Future<void> navigateToChat(String matchId) async {
  final currentUser = FirebaseAuth.instance.currentUser;
  if (currentUser == null) return;

  final matchDoc = await FirebaseFirestore.instance
      .collection('matches')
      .doc(matchId)
      .get();

  if (!matchDoc.exists) return;

  final matchData = matchDoc.data() as Map<String, dynamic>;

  final opponentUid =
      matchData['player1Uid'] == currentUser.uid
          ? matchData['player2Uid']
          : matchData['player1Uid'];

  final opponentSnap = await FirebaseFirestore.instance
      .collection('users')
      .doc(opponentUid)
      .get();

  if (!opponentSnap.exists) return;

  final opponentData = opponentSnap.data() as Map<String, dynamic>;

  navigatorKey.currentState?.pushAndRemoveUntil(
    MaterialPageRoute(
      builder: (_) => MatchChatScreen(
        matchId: matchId,
        otherPlayerUid: opponentUid,
        otherPlayerName: opponentData['name'] ?? 'Player',
        otherPlayerPhotoUrl: opponentData['photoUrl'] ?? '',
      ),
    ),
    (route) => route.isFirst,
  );
}

/// Navigates to MatchDetailScreen — used for match_reminder notifications
Future<void> navigateToMatchDetail(String matchId) async {
  final currentUser = FirebaseAuth.instance.currentUser;
  if (currentUser == null) return;

  final matchDoc = await FirebaseFirestore.instance
      .collection('matches')
      .doc(matchId)
      .get();

  if (!matchDoc.exists) return;

  final matchData = matchDoc.data() as Map<String, dynamic>;

  final opponentUid =
      matchData['player1Uid'] == currentUser.uid
          ? matchData['player2Uid']
          : matchData['player1Uid'];

  final opponentSnap = await FirebaseFirestore.instance
      .collection('users')
      .doc(opponentUid)
      .get();

  if (!opponentSnap.exists) return;

  final opponentData = opponentSnap.data() as Map<String, dynamic>;

  navigatorKey.currentState?.pushAndRemoveUntil(
    MaterialPageRoute(
      builder: (_) => MatchDetailScreen(
        matchDoc: matchDoc,
        opponentData: opponentData,
      ),
    ),
    (route) => route.isFirst,
  );
}

/// Routes to the correct screen based on notification type
Future<void> handleNotificationTap(Map<String, dynamic> data) async {
  final type = data['type'] as String? ?? '';
  final matchId = data['matchId'] as String?;

  // Wait until the navigator is ready
  if (navigatorKey.currentState == null) {
    await Future.delayed(const Duration(milliseconds: 500));
  }
  if (navigatorKey.currentState == null) return;

  if ((type == 'match_reminder' || type == 'match_stale_prompt') &&
      matchId != null) {
    await navigateToMatchDetail(matchId);
  } else if (type == 'match_request') {
    // Navigate to Incoming Requests screen so user can accept/reject
    navigatorKey.currentState?.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const IncomingRequestsScreen()),
      (route) => route.isFirst,
    );
  } else if (type == 'match_auto_cancelled') {
    // Nothing to open: the match is cancelled. The app just comes forward.
  } else if (type == 'doubles_linked') {
    // Someone added you to a doubles match → show it in History, where the
    // "This wasn't me" option lives.
    navigatorKey.currentState?.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MatchHistoryScreen()),
      (route) => route.isFirst,
    );
  } else if (type == 'linked_match_confirm' && matchId != null) {
    // Someone logged a match with you → read-only confirm/reject screen.
    navigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (_) => LinkedMatchConfirmScreen(matchId: matchId),
      ),
    );
  } else if (type == 'linked_match_outcome') {
    // Outcome of a match you sent: it's in History (confirmed) or just a notice.
    if (data['outcome'] != 'rejected') {
      navigatorKey.currentState?.pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MatchHistoryScreen()),
        (route) => route.isFirst,
      );
    }
  } else if ((type == 'deletion_request' || type == 'deletion_result') &&
      matchId != null) {
    // Other player asked to delete a match (or answered my request) → Match
    // Details, where the accept/reject (or the result) lives.
    final nav = navigatorKey.currentState;
    if (nav != null) await openMatchDetailsById(nav, matchId);
  } else if (type == 'level_update') {
    // Weekly reminder to pick a level in the new system → Edit Profile.
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      final doc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();
      final userData = doc.data();
      if (userData != null) {
        navigatorKey.currentState?.push(
          MaterialPageRoute(
            builder: (_) => EditProfileScreen(userData: userData),
          ),
        );
      }
    }
  } else if (type == 'rate_opponent' && matchId != null) {
    await openRateOpponentDialog(matchId);
  } else if (matchId != null) {
    // chat_message, match_accepted → open chat
    await navigateToChat(matchId);
  }
}

/// Opens the shared rate-opponent dialog directly on top of whatever
/// screen is currently showing, without navigating anywhere first —
/// tapping the "match complete, rate now" push notification should be
/// as low-friction as the in-app prompt right after submitting a result.
Future<void> openRateOpponentDialog(String matchId) async {
  final context = navigatorKey.currentContext;
  if (context == null) return;

  final currentUid = FirebaseAuth.instance.currentUser?.uid;
  if (currentUid == null) return;

  final matchDoc = await FirebaseFirestore.instance
      .collection('matches')
      .doc(matchId)
      .get();
  if (!matchDoc.exists) return;

  final data = matchDoc.data() as Map<String, dynamic>? ?? {};
  final players = List<String>.from(data['players'] ?? []);
  final opponentUid = players.firstWhere(
    (uid) => uid != currentUid,
    orElse: () => '',
  );
  if (opponentUid.isEmpty) return;

  if (!context.mounted) return;
  final loc = AppLocalizations.of(context)!;

  await showRateOpponentDialog(
    context,
    loc,
    matchId: matchId,
    ratedUid: opponentUid,
    raterUid: currentUid,
  );
}

class AuthTest extends StatefulWidget {
  const AuthTest({super.key});

  @override
  State<AuthTest> createState() => _AuthTestState();
}

class _AuthTestState extends State<AuthTest> with WidgetsBindingObserver {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool _fcmInitialized = false;

  // Prevents double-tapping the Google Sign-In button while the account
  // picker + Firebase credential exchange + ensureUserDocument() write are
  // in flight — that round trip can take a few seconds with no other
  // visual feedback, which led users to tap again thinking it hadn't
  // registered. Drives both disabling the button and swapping its content
  // for a spinner.
  bool _isSigningIn = false;

  // ── Presence heartbeat ──
  // Keeps users/{uid}.lastActive fresh while the app is in the foreground
  // so other screens (e.g. Available Players) can derive an "online" dot
  // from `now - lastActive < 2 minutes` with no extra listener/service.
  static const _presenceInterval = Duration(seconds: 45);
  Timer? _presenceTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    FirebaseAuth.instance.authStateChanges().listen((user) {
      if (user != null && !_fcmInitialized) {
        _fcmInitialized = true;
        setupFCM();
      }
      if (user != null) {
        _startPresenceHeartbeat();
      } else {
        // Reset flag on sign-out so fresh token is fetched on next login
        _fcmInitialized = false;
        _stopPresenceHeartbeat();
      }
    });

    // When app opened from background
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      Future.delayed(const Duration(milliseconds: 500), () {
        handleNotificationTap(message.data);
      });
    });

    // When app opened from terminated state
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        // Longer delay needed — navigator not ready immediately on cold start
        Future.delayed(const Duration(milliseconds: 1500), () {
          handleNotificationTap(message.data);
        });
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _presenceTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_auth.currentUser == null) return;

    if (state == AppLifecycleState.resumed) {
      _startPresenceHeartbeat();
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      // Stop writing lastActive while backgrounded — the "online" dot
      // self-expires 2 minutes after the last write anyway.
      _stopPresenceHeartbeat();
    }
  }

  void _startPresenceHeartbeat() {
    _updateLastActive();
    _presenceTimer?.cancel();
    _presenceTimer = Timer.periodic(
      _presenceInterval,
      (_) => _updateLastActive(),
    );
  }

  void _stopPresenceHeartbeat() {
    _presenceTimer?.cancel();
    _presenceTimer = null;
  }

  Future<void> _updateLastActive() async {
    final user = _auth.currentUser;
    if (user == null) return;

    await FirebaseFirestore.instance.collection('users').doc(user.uid).set(
      {'lastActive': FieldValue.serverTimestamp()},
      SetOptions(merge: true),
    );
  }

  Future<void> signInWithGoogle() async {
    if (_isSigningIn) return;
    setState(() => _isSigningIn = true);
    try {
      // The serverClientId (web client ID) is required for Firebase Auth
      // to correctly identify the OAuth client when using Google Sign-In
      const webClientId =
          '619706153138-vbhd2pmm4desced8n8n63trhq3s1glfg.apps.googleusercontent.com';

      final GoogleSignIn googleSignIn = GoogleSignIn(
        // iOS needs its own OAuth client ID (from the iOS app registered in
        // Firebase); null on Android, and on iOS falls back to the value in
        // GoogleService-Info.plist if firebase_options.dart doesn't have it.
        clientId: defaultTargetPlatform == TargetPlatform.iOS
            ? DefaultFirebaseOptions.currentPlatform.iosClientId
            : null,
        serverClientId: webClientId,
      );

      // Force account picker every time
      await googleSignIn.signOut();

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) return;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: googleAuth.accessToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;

      if (user != null) {
        await ensureUserDocument(user);
      }
    } catch (e) {
      debugPrint('❌ Google sign-in failed: $e');
    } finally {
      if (mounted) setState(() => _isSigningIn = false);
    }
  }

  /// Sign in with Apple (iPhone only — the button is hidden on Android).
  /// Shares the _isSigningIn guard with the Google button so the two can't
  /// run at once.
  Future<void> signInWithApple() async {
    if (_isSigningIn) return;
    setState(() => _isSigningIn = true);
    try {
      final userCredential = await AppleAuthService.signIn();
      final user = userCredential?.user;
      if (user != null) {
        await ensureUserDocument(user);
      }
    } catch (e) {
      debugPrint('❌ Apple sign-in failed: $e');
    } finally {
      if (mounted) setState(() => _isSigningIn = false);
    }
  }

  Future<void> signOut() async {
    try {
      await GoogleSignIn().signOut();
      await _auth.signOut();
    } catch (e) {
      debugPrint('❌ Sign out failed: $e');
    }
  }

  /// Creates or repairs the user document without overwriting
  /// any fields that CompleteProfileScreen has already set.
  ///
  /// Strategy:
  /// - Read the document first
  /// - Only write fields that are genuinely missing (null or absent)
  /// - Never write null over a non-null value
  Future<void> ensureUserDocument(User user) async {
    final ref = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid);

    final snap = await ref.get();
    final existing = snap.data() ?? {};

    // Build a map of ONLY the fields that are missing or empty
    final Map<String, dynamic> toWrite = {};

    // Auth-derived fields — always safe to write from Google account
    // Only update if missing to avoid overwriting custom display names
    if (_isMissing(existing, 'uid')) toWrite['uid'] = user.uid;
    if (_isMissing(existing, 'name')) {
      toWrite['name'] = user.displayName ?? 'Unknown';
    }
    if (_isMissing(existing, 'email')) toWrite['email'] = user.email;
    if (_isMissing(existing, 'photoUrl')) toWrite['photoUrl'] = user.photoURL;
    if (_isMissing(existing, 'createdAt')) {
      toWrite['createdAt'] = FieldValue.serverTimestamp();
    }

    // Profile fields — only set to null if completely absent
    // Never overwrite values set by CompleteProfileScreen
    if (!existing.containsKey('tennisLevel')) toWrite['tennisLevel'] = null;
    if (!existing.containsKey('availability')) toWrite['availability'] = [];
    if (!existing.containsKey('birthDate')) toWrite['birthDate'] = null;
    if (!existing.containsKey('city')) toWrite['city'] = null;
    if (!existing.containsKey('country')) toWrite['country'] = null;

    // Always update locale so Cloud Functions send notifications
    // in the user's device language
    final locale = PlatformDispatcher.instance.locale.languageCode;
    toWrite['locale'] = locale;

    if (toWrite.isNotEmpty) {
      // merge: true so we never wipe fields not in toWrite
      await ref.set(toWrite, SetOptions(merge: true));
      } else {
      }
  }

  /// Returns true if the field is absent OR its value is null/empty string
  bool _isMissing(Map<String, dynamic> data, String key) {
    if (!data.containsKey(key)) return true;
    final value = data[key];
    if (value == null) return true;
    if (value is String && value.isEmpty) return true;
    return false;
  }

  Future<void> setupFCM() async {
    final messaging = FirebaseMessaging.instance;

    // Delete the cached token first to force a completely fresh one.
    // Without this, getToken() returns the same cached token even after
    // it has been invalidated or deleted from Firestore.
    try {
      await messaging.deleteToken();
    } catch (e) {
      debugPrint('FCM deleteToken error (non-fatal): $e');
    }

    // iOS: the FCM token can only be issued once Apple has handed the app
    // its APNs token, which may arrive a moment after launch (and never
    // does on the simulator). Wait for it briefly instead of letting
    // getToken() throw 'apns-token-not-set'.
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      String? apnsToken;
      for (var i = 0; i < 10 && apnsToken == null; i++) {
        apnsToken = await messaging.getAPNSToken();
        if (apnsToken == null) {
          await Future.delayed(const Duration(seconds: 1));
        }
      }
      if (apnsToken == null) {
        debugPrint('⚠️ APNs token not available (simulator or push not set up)');
      }
    }

    // Now request a fresh token from FCM servers
    try {
      final token = await messaging.getToken();

      if (token != null) {
        await saveFcmToken(token);
        debugPrint('✅ Fresh FCM token saved');
      }
    } catch (e) {
      debugPrint('FCM getToken error (non-fatal): $e');
    }

    // Listen for future token refreshes
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
      await saveFcmToken(newToken);
    });
  }

  Future<void> saveFcmToken(String token) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final userRef =
        FirebaseFirestore.instance.collection('users').doc(user.uid);

    await userRef.set({
      'fcmTokens': {token: true}
    }, SetOptions(merge: true));

    debugPrint('✅ FCM token saved');
  }

  Widget _featureItem({required IconData icon, required String text}) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.25),
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }

  // Cache the ensureUserDocument future so FutureBuilder doesn't
  // re-call it on every rebuild — only re-runs when user UID changes
  Future<void>? _ensureFuture;
  String? _ensureUid;

  Future<void> _getEnsureFuture(User user) {
    if (_ensureUid != user.uid) {
      _ensureUid = user.uid;
      _ensureFuture = ensureUserDocument(user);
    }
    return _ensureFuture!;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _auth.authStateChanges(),
      builder: (context, authSnapshot) {

        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = authSnapshot.data;

        if (user == null) {
          final loc = AppLocalizations.of(context)!;

          return Scaffold(
            body: Stack(
              children: [
                // ── Background gradient ──
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF0D3B1E), Color(0xFF1B5E20), Color(0xFF2E7D32)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0.0, 0.5, 1.0],
                    ),
                  ),
                ),

                // ── Tennis court lines at bottom ──
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: CustomPaint(
                    size: const Size(double.infinity, 180),
                    painter: _CourtLinesPainter(),
                  ),
                ),

                // ── Main content ──
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      children: [

                        const SizedBox(height: 48),

                        // ── Logo + Title ──
                        Column(
                          children: [
                            // Custom tennis ball logo
                            CustomPaint(
                              size: const Size(100, 100),
                              painter: _TennisBallPainter(),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              "Tennis Match",
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: 0.5,
                                height: 1.0,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // ── Tagline ──
                        Text(
                          loc.loginSubtitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.white70,
                            fontStyle: FontStyle.italic,
                            height: 1.4,
                          ),
                        ),

                        const SizedBox(height: 36),

                        // ── Feature card ──
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 22),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.2),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              _featureItem(
                                icon: Icons.assignment_outlined,
                                text: loc.featureRecord,
                              ),
                              const SizedBox(height: 16),
                              _featureItem(
                                icon: Icons.people_outline,
                                text: loc.featureMatchByLevel,
                              ),
                              const SizedBox(height: 16),
                              _featureItem(
                                icon: Icons.calendar_today_outlined,
                                text: loc.featureAvailability,
                              ),
                              const SizedBox(height: 16),
                              _featureItem(
                                icon: Icons.chat_bubble_outline,
                                text: loc.featureChat,
                              ),
                            ],
                          ),
                        ),

                        const Spacer(),

                        // ── Google Sign-In button ──
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.25),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed:
                                  _isSigningIn ? null : signInWithGoogle,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black87,
                                disabledBackgroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                elevation: 0,
                              ),
                              child: _isSigningIn
                                  ? const SizedBox(
                                      height: 22,
                                      width: 22,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        valueColor: AlwaysStoppedAnimation<Color>(
                                          Colors.black54,
                                        ),
                                      ),
                                    )
                                  : Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Image.network(
                                          "https://developers.google.com/identity/images/g-logo.png",
                                          height: 22,
                                        ),
                                        const SizedBox(width: 12),
                                        Text(
                                          loc.signInWithGoogle,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                        ),

                        // ── Sign in with Apple (iPhone only) ──
                        if (AppleAuthService.isSupported) ...[
                          const SizedBox(height: 12),
                          SignInWithAppleButton(
                            onPressed:
                                _isSigningIn ? () {} : signInWithApple,
                            text: loc.signInWithApple,
                            height: 52,
                            style: SignInWithAppleButtonStyle.black,
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ],

                        const SizedBox(height: 14),

                        Text(
                          loc.loginDisclaimer,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.white38,
                          ),
                        ),

                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        // Use FutureBuilder to wait for ensureUserDocument to finish
        // writing before streaming — prevents the CompleteProfileScreen flash
        return FutureBuilder<void>(
          future: _getEnsureFuture(user),
          builder: (context, ensureSnapshot) {
            if (ensureSnapshot.connectionState != ConnectionState.done) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }

            return StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(user.uid)
                  .snapshots(),
              builder: (context, userSnapshot) {

                if (userSnapshot.connectionState == ConnectionState.waiting) {
                  return const Scaffold(
                    body: Center(child: CircularProgressIndicator()),
                  );
                }

                if (!userSnapshot.hasData || !userSnapshot.data!.exists) {
                  return Scaffold(
                    body: Center(
                      child: Text(AppLocalizations.of(context)!.userProfileNotFound),
                    ),
                  );
                }

                final rawData = userSnapshot.data!.data();
                if (rawData == null) {
                  return const Scaffold(
                    body: Center(child: CircularProgressIndicator()),
                  );
                }

                final Map<String, dynamic> data = rawData as Map<String, dynamic>;

                bool isEmpty(value) => value == null || value.toString().isEmpty;

                final isProfileIncomplete =
                    isEmpty(data['tennisLevel']) ||
                    data['birthDate'] == null ||
                    isEmpty(data['city']) ||
                    isEmpty(data['country']);

                if (isProfileIncomplete) {
                  return const CompleteProfileScreen();
                }

                return HomeScreen(
                  currentUser: user,
                  userData: data,
                );
              },
            );
          },
        );
      },
    );
  }
}


// ══════════════════════════════════════════════════════════════
// Tennis Ball Logo Painter
// Draws a realistic tennis ball with curved seam lines
// ══════════════════════════════════════════════════════════════
class _TennisBallPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // ── Outer glow / shadow ──
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.35)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
    canvas.drawCircle(center + const Offset(0, 4), radius, shadowPaint);

    // ── Ball body — tennis yellow-green ──
    final ballPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.3, -0.3),
        radius: 0.9,
        colors: const [Color(0xFFCCE040), Color(0xFFADC417)],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, ballPaint);

    // ── Subtle highlight (top-left shine) ──
    final highlightPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.4, -0.5),
        radius: 0.5,
        colors: [
          Colors.white.withValues(alpha: 0.35),
          Colors.white.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, highlightPaint);

    // ── Seam lines — white curved paths ──
    final seamPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.9)
      ..strokeWidth = size.width * 0.045
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Left seam — S-curve on left side
    final leftSeam = Path();
    leftSeam.moveTo(center.dx - radius * 0.1, center.dy - radius * 0.85);
    leftSeam.cubicTo(
      center.dx - radius * 0.75, center.dy - radius * 0.55,
      center.dx - radius * 0.75, center.dy + radius * 0.55,
      center.dx - radius * 0.1, center.dy + radius * 0.85,
    );

    // Right seam — mirror S-curve on right side
    final rightSeam = Path();
    rightSeam.moveTo(center.dx + radius * 0.1, center.dy - radius * 0.85);
    rightSeam.cubicTo(
      center.dx + radius * 0.75, center.dy - radius * 0.55,
      center.dx + radius * 0.75, center.dy + radius * 0.55,
      center.dx + radius * 0.1, center.dy + radius * 0.85,
    );

    // Clip seams to ball circle
    canvas.save();
    canvas.clipPath(Path()..addOval(
      Rect.fromCircle(center: center, radius: radius - 1),
    ));
    canvas.drawPath(leftSeam, seamPaint);
    canvas.drawPath(rightSeam, seamPaint);
    canvas.restore();

    // ── Thin dark border ──
    final borderPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawCircle(center, radius - 0.5, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ══════════════════════════════════════════════════════════════
// Tennis Court Lines Painter
// Draws subtle court line pattern at the bottom of the screen
// ══════════════════════════════════════════════════════════════
class _CourtLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    // Baseline
    canvas.drawLine(
      Offset(0, size.height * 0.85),
      Offset(size.width, size.height * 0.85),
      paint,
    );

    // Service line
    canvas.drawLine(
      Offset(0, size.height * 0.55),
      Offset(size.width, size.height * 0.55),
      paint,
    );

    // Net line
    final netPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.09)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(0, size.height * 0.25),
      Offset(size.width, size.height * 0.25),
      netPaint,
    );

    // Center service line (vertical)
    canvas.drawLine(
      Offset(size.width / 2, size.height * 0.25),
      Offset(size.width / 2, size.height * 0.85),
      paint,
    );

    // Left singles sideline
    canvas.drawLine(
      Offset(size.width * 0.12, 0),
      Offset(size.width * 0.12, size.height),
      paint,
    );

    // Right singles sideline
    canvas.drawLine(
      Offset(size.width * 0.88, 0),
      Offset(size.width * 0.88, size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}