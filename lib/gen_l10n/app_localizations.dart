import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen_l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Tennis Match'**
  String get appTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track every match. Improve every day.'**
  String get loginSubtitle;

  /// No description provided for @featureMatchByLevel.
  ///
  /// In en, this message translates to:
  /// **'Find players at your level'**
  String get featureMatchByLevel;

  /// No description provided for @featureAvailability.
  ///
  /// In en, this message translates to:
  /// **'Play based on your availability'**
  String get featureAvailability;

  /// No description provided for @featureChat.
  ///
  /// In en, this message translates to:
  /// **'Chat and coordinate with your opponents'**
  String get featureChat;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Tennis Match Login'**
  String get loginTitle;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get signInWithGoogle;

  /// No description provided for @signInWithApple.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get signInWithApple;

  /// No description provided for @userProfileNotFound.
  ///
  /// In en, this message translates to:
  /// **'User profile not found'**
  String get userProfileNotFound;

  /// No description provided for @signOutConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out?'**
  String get signOutConfirmation;

  /// No description provided for @findPlayers.
  ///
  /// In en, this message translates to:
  /// **'Find Players'**
  String get findPlayers;

  /// No description provided for @myMatches.
  ///
  /// In en, this message translates to:
  /// **'My Scheduled Matches'**
  String get myMatches;

  /// No description provided for @matchHistory.
  ///
  /// In en, this message translates to:
  /// **'Match History'**
  String get matchHistory;

  /// No description provided for @myStats.
  ///
  /// In en, this message translates to:
  /// **'My Stats'**
  String get myStats;

  /// No description provided for @incomingRequests.
  ///
  /// In en, this message translates to:
  /// **'Incoming Match Requests'**
  String get incomingRequests;

  /// No description provided for @outgoingRequests.
  ///
  /// In en, this message translates to:
  /// **'Outgoing Requests'**
  String get outgoingRequests;

  /// No description provided for @matchRequestsTile.
  ///
  /// In en, this message translates to:
  /// **'Match Requests'**
  String get matchRequestsTile;

  /// No description provided for @matchRequestsIncomingTab.
  ///
  /// In en, this message translates to:
  /// **'Incoming'**
  String get matchRequestsIncomingTab;

  /// No description provided for @matchRequestsOutgoingTab.
  ///
  /// In en, this message translates to:
  /// **'Outgoing'**
  String get matchRequestsOutgoingTab;

  /// No description provided for @logMatchTile.
  ///
  /// In en, this message translates to:
  /// **'Log Match'**
  String get logMatchTile;

  /// No description provided for @logMatchChooserTitle.
  ///
  /// In en, this message translates to:
  /// **'What kind of match?'**
  String get logMatchChooserTitle;

  /// No description provided for @myActivityTile.
  ///
  /// In en, this message translates to:
  /// **'My Activity'**
  String get myActivityTile;

  /// No description provided for @myActivityChooserTitle.
  ///
  /// In en, this message translates to:
  /// **'What would you like to see?'**
  String get myActivityChooserTitle;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @sendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send Feedback'**
  String get sendFeedback;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About the app'**
  String get aboutApp;

  /// No description provided for @aboutVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version {version} ({buildNumber})'**
  String aboutVersionLabel(String version, String buildNumber);

  /// No description provided for @rateUsOnGooglePlay.
  ///
  /// In en, this message translates to:
  /// **'Rate us on Google Play'**
  String get rateUsOnGooglePlay;

  /// No description provided for @rateUsOnAppStore.
  ///
  /// In en, this message translates to:
  /// **'Rate us on the App Store'**
  String get rateUsOnAppStore;

  /// No description provided for @loggedOutSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Logged out successfully'**
  String get loggedOutSuccessfully;

  /// No description provided for @loginDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'We never post anything without your permission.'**
  String get loginDisclaimer;

  /// No description provided for @selectLevel.
  ///
  /// In en, this message translates to:
  /// **'Choose level'**
  String get selectLevel;

  /// No description provided for @mon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get mon;

  /// No description provided for @tue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tue;

  /// No description provided for @wed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wed;

  /// No description provided for @thu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thu;

  /// No description provided for @fri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get fri;

  /// No description provided for @sat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get sat;

  /// No description provided for @sun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sun;

  /// No description provided for @monFull.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get monFull;

  /// No description provided for @tueFull.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get tueFull;

  /// No description provided for @wedFull.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get wedFull;

  /// No description provided for @thuFull.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get thuFull;

  /// No description provided for @friFull.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get friFull;

  /// No description provided for @satFull.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get satFull;

  /// No description provided for @sunFull.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get sunFull;

  /// No description provided for @levelBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get levelBeginner;

  /// No description provided for @levelIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get levelIntermediate;

  /// No description provided for @levelAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get levelAdvanced;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @statusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get statusConfirmed;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @discardMatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard this match?'**
  String get discardMatchTitle;

  /// No description provided for @discardMatchMessage.
  ///
  /// In en, this message translates to:
  /// **'The score and details you\'ve entered haven\'t been saved yet. If you go back now, they\'ll be lost.'**
  String get discardMatchMessage;

  /// No description provided for @discardButton.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discardButton;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get processing;

  /// No description provided for @waitingForResponse.
  ///
  /// In en, this message translates to:
  /// **'Waiting for response'**
  String get waitingForResponse;

  /// No description provided for @requestMatch.
  ///
  /// In en, this message translates to:
  /// **'Request Match'**
  String get requestMatch;

  /// No description provided for @cancelRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel Request'**
  String get cancelRequest;

  /// No description provided for @requestSent.
  ///
  /// In en, this message translates to:
  /// **'Match request sent 🎾'**
  String get requestSent;

  /// No description provided for @requestAlreadySent.
  ///
  /// In en, this message translates to:
  /// **'Match request already sent'**
  String get requestAlreadySent;

  /// No description provided for @playAgain.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get playAgain;

  /// No description provided for @recentOpponents.
  ///
  /// In en, this message translates to:
  /// **'Recent opponents'**
  String get recentOpponents;

  /// No description provided for @achievementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievementsTitle;

  /// No description provided for @achievementsUnlockedCount.
  ///
  /// In en, this message translates to:
  /// **'{unlocked} of {total} unlocked'**
  String achievementsUnlockedCount(int unlocked, int total);

  /// No description provided for @badgeGroupPlaying.
  ///
  /// In en, this message translates to:
  /// **'Playing'**
  String get badgeGroupPlaying;

  /// No description provided for @badgeGroupSocial.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get badgeGroupSocial;

  /// No description provided for @badgeGroupPerformance.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get badgeGroupPerformance;

  /// No description provided for @badgeGroupReputation.
  ///
  /// In en, this message translates to:
  /// **'Reputation'**
  String get badgeGroupReputation;

  /// No description provided for @badgeFirstMatchTitle.
  ///
  /// In en, this message translates to:
  /// **'First match'**
  String get badgeFirstMatchTitle;

  /// No description provided for @badgeFirstMatchDesc.
  ///
  /// In en, this message translates to:
  /// **'Play and record your first match.'**
  String get badgeFirstMatchDesc;

  /// No description provided for @badgeMatchesTitle.
  ///
  /// In en, this message translates to:
  /// **'{n} matches played'**
  String badgeMatchesTitle(int n);

  /// No description provided for @badgeMatchesDesc.
  ///
  /// In en, this message translates to:
  /// **'Play {n} matches.'**
  String badgeMatchesDesc(int n);

  /// No description provided for @badgeWeekStreakTitle.
  ///
  /// In en, this message translates to:
  /// **'{n}-week streak'**
  String badgeWeekStreakTitle(int n);

  /// No description provided for @badgeWeekStreakDesc.
  ///
  /// In en, this message translates to:
  /// **'Play at least one match for {n} weeks in a row.'**
  String badgeWeekStreakDesc(int n);

  /// No description provided for @badgeOpponentsTitle.
  ///
  /// In en, this message translates to:
  /// **'{n} different opponents'**
  String badgeOpponentsTitle(int n);

  /// No description provided for @badgeOpponentsDesc.
  ///
  /// In en, this message translates to:
  /// **'Play against {n} different players.'**
  String badgeOpponentsDesc(int n);

  /// No description provided for @badgeRivalryTitle.
  ///
  /// In en, this message translates to:
  /// **'Rivalry'**
  String get badgeRivalryTitle;

  /// No description provided for @badgeRivalryDesc.
  ///
  /// In en, this message translates to:
  /// **'Play {n} matches against the same player.'**
  String badgeRivalryDesc(int n);

  /// No description provided for @badgeFirstRatingTitle.
  ///
  /// In en, this message translates to:
  /// **'Fair play'**
  String get badgeFirstRatingTitle;

  /// No description provided for @badgeFirstRatingDesc.
  ///
  /// In en, this message translates to:
  /// **'Rate an opponent after a match.'**
  String get badgeFirstRatingDesc;

  /// No description provided for @badgeFirstWinTitle.
  ///
  /// In en, this message translates to:
  /// **'First win'**
  String get badgeFirstWinTitle;

  /// No description provided for @badgeFirstWinDesc.
  ///
  /// In en, this message translates to:
  /// **'Win your first match.'**
  String get badgeFirstWinDesc;

  /// No description provided for @badgeWinStreakTitle.
  ///
  /// In en, this message translates to:
  /// **'{n} wins in a row'**
  String badgeWinStreakTitle(int n);

  /// No description provided for @badgeWinStreakDesc.
  ///
  /// In en, this message translates to:
  /// **'Win {n} matches in a row.'**
  String badgeWinStreakDesc(int n);

  /// No description provided for @badgeBagelTitle.
  ///
  /// In en, this message translates to:
  /// **'Bagel'**
  String get badgeBagelTitle;

  /// No description provided for @badgeBagelDesc.
  ///
  /// In en, this message translates to:
  /// **'Win a set 6-0.'**
  String get badgeBagelDesc;

  /// No description provided for @badgeTiebreakTitle.
  ///
  /// In en, this message translates to:
  /// **'Clutch'**
  String get badgeTiebreakTitle;

  /// No description provided for @badgeTiebreakDesc.
  ///
  /// In en, this message translates to:
  /// **'Win a set in a tiebreak.'**
  String get badgeTiebreakDesc;

  /// No description provided for @badgeGiantTitle.
  ///
  /// In en, this message translates to:
  /// **'Giant killer'**
  String get badgeGiantTitle;

  /// No description provided for @badgeGiantDesc.
  ///
  /// In en, this message translates to:
  /// **'Beat a player whose ranking score is well above yours.'**
  String get badgeGiantDesc;

  /// No description provided for @badgeReputationTitle.
  ///
  /// In en, this message translates to:
  /// **'Great sport'**
  String get badgeReputationTitle;

  /// No description provided for @badgeReputationDesc.
  ///
  /// In en, this message translates to:
  /// **'Keep a 4.5+ average rating after at least 5 ratings.'**
  String get badgeReputationDesc;

  /// No description provided for @weekStreakChip.
  ///
  /// In en, this message translates to:
  /// **'Weekly streak: {weeks}'**
  String weekStreakChip(int weeks);

  /// No description provided for @weekStreakStart.
  ///
  /// In en, this message translates to:
  /// **'Play this week to start a streak'**
  String get weekStreakStart;

  /// No description provided for @weekStreakKeepAlive.
  ///
  /// In en, this message translates to:
  /// **'Play this week to keep your streak'**
  String get weekStreakKeepAlive;

  /// No description provided for @monthGoalProgress.
  ///
  /// In en, this message translates to:
  /// **'{done}/{goal} this month'**
  String monthGoalProgress(int done, int goal);

  /// No description provided for @bestWeekStreak.
  ///
  /// In en, this message translates to:
  /// **'Best streak: {n}'**
  String bestWeekStreak(int n);

  /// No description provided for @achievementUnlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Achievement unlocked!'**
  String get achievementUnlockedTitle;

  /// No description provided for @achievementNice.
  ///
  /// In en, this message translates to:
  /// **'Nice!'**
  String get achievementNice;

  /// No description provided for @achievementViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all achievements'**
  String get achievementViewAll;

  /// No description provided for @recapTitle.
  ///
  /// In en, this message translates to:
  /// **'Your {month} in tennis'**
  String recapTitle(String month);

  /// No description provided for @recapHomeCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Your {month} recap is ready'**
  String recapHomeCardTitle(String month);

  /// No description provided for @recapHomeCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap to see your month in tennis'**
  String get recapHomeCardSubtitle;

  /// No description provided for @recapNudgeTitle.
  ///
  /// In en, this message translates to:
  /// **'No matches in {month}'**
  String recapNudgeTitle(String month);

  /// No description provided for @recapNudgeBody.
  ///
  /// In en, this message translates to:
  /// **'Find a player and start {nextMonth} on court.'**
  String recapNudgeBody(String nextMonth);

  /// No description provided for @recapNudgeButton.
  ///
  /// In en, this message translates to:
  /// **'Find players'**
  String get recapNudgeButton;

  /// No description provided for @recapVsPrevious.
  ///
  /// In en, this message translates to:
  /// **'{diff} vs previous month'**
  String recapVsPrevious(String diff);

  /// No description provided for @recapSameAsPrevious.
  ///
  /// In en, this message translates to:
  /// **'Same as the previous month'**
  String get recapSameAsPrevious;

  /// No description provided for @recapRecord.
  ///
  /// In en, this message translates to:
  /// **'{wins}W - {losses}L - {ties}T'**
  String recapRecord(int wins, int losses, int ties);

  /// No description provided for @recapTimeOnCourt.
  ///
  /// In en, this message translates to:
  /// **'Time on court'**
  String get recapTimeOnCourt;

  /// No description provided for @recapHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String recapHoursMinutes(int hours, int minutes);

  /// No description provided for @recapNewOpponents.
  ///
  /// In en, this message translates to:
  /// **'{n} new to you'**
  String recapNewOpponents(int n);

  /// No description provided for @recapTopOpponent.
  ///
  /// In en, this message translates to:
  /// **'Most played: {name} ({n})'**
  String recapTopOpponent(String name, int n);

  /// No description provided for @recapHighlightTitle.
  ///
  /// In en, this message translates to:
  /// **'Highlight of the month'**
  String get recapHighlightTitle;

  /// No description provided for @recapHighlightBagel.
  ///
  /// In en, this message translates to:
  /// **'You won a set 6-0!'**
  String get recapHighlightBagel;

  /// No description provided for @recapHighlightTiebreak.
  ///
  /// In en, this message translates to:
  /// **'You won a set in a tiebreak'**
  String get recapHighlightTiebreak;

  /// No description provided for @recapHighlightBigWin.
  ///
  /// In en, this message translates to:
  /// **'Biggest win: {score}'**
  String recapHighlightBigWin(String score);

  /// No description provided for @recapHighlightNone.
  ///
  /// In en, this message translates to:
  /// **'Every match counts. Keep playing!'**
  String get recapHighlightNone;

  /// No description provided for @recapCourtTitle.
  ///
  /// In en, this message translates to:
  /// **'Your favorite court'**
  String get recapCourtTitle;

  /// No description provided for @recapCourtCount.
  ///
  /// In en, this message translates to:
  /// **'{n} matches there'**
  String recapCourtCount(int n);

  /// No description provided for @recapStreakTitle.
  ///
  /// In en, this message translates to:
  /// **'Consistency'**
  String get recapStreakTitle;

  /// No description provided for @recapBadgesCount.
  ///
  /// In en, this message translates to:
  /// **'{n} achievements unlocked'**
  String recapBadgesCount(int n);

  /// No description provided for @recapShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get recapShare;

  /// No description provided for @recapShareText.
  ///
  /// In en, this message translates to:
  /// **'My month in tennis, tracked with Tennis Match: {link}'**
  String recapShareText(String link);

  /// No description provided for @recapSeeLastMonth.
  ///
  /// In en, this message translates to:
  /// **'Last month\'s recap'**
  String get recapSeeLastMonth;

  /// No description provided for @recapShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share the image'**
  String get recapShareFailed;

  /// No description provided for @linkPlayerSearch.
  ///
  /// In en, this message translates to:
  /// **'Find a registered player'**
  String get linkPlayerSearch;

  /// No description provided for @linkPlayerHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get linkPlayerHint;

  /// No description provided for @linkPlayerNoResults.
  ///
  /// In en, this message translates to:
  /// **'No players found'**
  String get linkPlayerNoResults;

  /// No description provided for @linkPlayerRemove.
  ///
  /// In en, this message translates to:
  /// **'Unlink player'**
  String get linkPlayerRemove;

  /// No description provided for @linkPlayersHint.
  ///
  /// In en, this message translates to:
  /// **'Tip: link registered players so the match also appears in their history.'**
  String get linkPlayersHint;

  /// No description provided for @doublesNotMe.
  ///
  /// In en, this message translates to:
  /// **'This wasn\'t me'**
  String get doublesNotMe;

  /// No description provided for @doublesNotMeTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove yourself from this match?'**
  String get doublesNotMeTitle;

  /// No description provided for @doublesNotMeBody.
  ///
  /// In en, this message translates to:
  /// **'It will disappear from your history and stats. The other players keep it.'**
  String get doublesNotMeBody;

  /// No description provided for @doublesNotMeDone.
  ///
  /// In en, this message translates to:
  /// **'You were removed from this match'**
  String get doublesNotMeDone;

  /// No description provided for @deleteLinkedDoublesWarning.
  ///
  /// In en, this message translates to:
  /// **'This match is also in the history of players you linked. Deleting it removes it for everyone.'**
  String get deleteLinkedDoublesWarning;

  /// No description provided for @rematchIncomingPending.
  ///
  /// In en, this message translates to:
  /// **'This player already sent you a request. Check Match Requests to respond.'**
  String get rematchIncomingPending;

  /// No description provided for @rematchAlreadyScheduled.
  ///
  /// In en, this message translates to:
  /// **'You already have a scheduled match with this player.'**
  String get rematchAlreadyScheduled;

  /// No description provided for @matchRequestAccepted.
  ///
  /// In en, this message translates to:
  /// **'Match request accepted'**
  String get matchRequestAccepted;

  /// No description provided for @matchRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'Match request rejected'**
  String get matchRequestRejected;

  /// No description provided for @requestRejected.
  ///
  /// In en, this message translates to:
  /// **'Request rejected'**
  String get requestRejected;

  /// No description provided for @matchAccepted.
  ///
  /// In en, this message translates to:
  /// **'Match accepted'**
  String get matchAccepted;

  /// No description provided for @matchCancelled.
  ///
  /// In en, this message translates to:
  /// **'Match cancelled'**
  String get matchCancelled;

  /// No description provided for @availabilityHint.
  ///
  /// In en, this message translates to:
  /// **'Select the days you are available to play'**
  String get availabilityHint;

  /// No description provided for @selectCountry.
  ///
  /// In en, this message translates to:
  /// **'Select country'**
  String get selectCountry;

  /// No description provided for @noIncomingRequests.
  ///
  /// In en, this message translates to:
  /// **'No incoming match requests'**
  String get noIncomingRequests;

  /// No description provided for @noOutgoingRequests.
  ///
  /// In en, this message translates to:
  /// **'No outgoing requests'**
  String get noOutgoingRequests;

  /// No description provided for @noPlayersAvailable.
  ///
  /// In en, this message translates to:
  /// **'No players available'**
  String get noPlayersAvailable;

  /// No description provided for @searchPlayerHint.
  ///
  /// In en, this message translates to:
  /// **'Search player by name'**
  String get searchPlayerHint;

  /// No description provided for @noSearchResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No players found'**
  String get noSearchResultsTitle;

  /// No description provided for @noSearchResultsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Try a different name'**
  String get noSearchResultsSubtitle;

  /// No description provided for @noMatchesFound.
  ///
  /// In en, this message translates to:
  /// **'No matches found'**
  String get noMatchesFound;

  /// No description provided for @noActiveMatches.
  ///
  /// In en, this message translates to:
  /// **'No active matches'**
  String get noActiveMatches;

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet 👋'**
  String get noMessagesYet;

  /// No description provided for @noMatchHistory.
  ///
  /// In en, this message translates to:
  /// **'No match history yet'**
  String get noMatchHistory;

  /// No description provided for @playerProfile.
  ///
  /// In en, this message translates to:
  /// **'Player Profile'**
  String get playerProfile;

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// No description provided for @birthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth date'**
  String get birthDate;

  /// No description provided for @yourTennisLevel.
  ///
  /// In en, this message translates to:
  /// **'Your tennis level'**
  String get yourTennisLevel;

  /// No description provided for @availability.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get availability;

  /// No description provided for @noAvailability.
  ///
  /// In en, this message translates to:
  /// **'No availability set'**
  String get noAvailability;

  /// No description provided for @availablePlayers.
  ///
  /// In en, this message translates to:
  /// **'Available Players'**
  String get availablePlayers;

  /// No description provided for @notLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'Not logged in'**
  String get notLoggedIn;

  /// No description provided for @loginToFindPlayers.
  ///
  /// In en, this message translates to:
  /// **'Please log in to find players'**
  String get loginToFindPlayers;

  /// No description provided for @failedToLoadProfile.
  ///
  /// In en, this message translates to:
  /// **'Failed to load your profile'**
  String get failedToLoadProfile;

  /// No description provided for @failedToLoadPlayers.
  ///
  /// In en, this message translates to:
  /// **'Failed to load players'**
  String get failedToLoadPlayers;

  /// No description provided for @failedToLoadUser.
  ///
  /// In en, this message translates to:
  /// **'Failed to load user'**
  String get failedToLoadUser;

  /// No description provided for @failedToLoadOutgoing.
  ///
  /// In en, this message translates to:
  /// **'Failed to load outgoing requests'**
  String get failedToLoadOutgoing;

  /// No description provided for @incomingRequestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Match requests you receive will appear here'**
  String get incomingRequestsSubtitle;

  /// No description provided for @outgoingRequestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Requests you send will appear here'**
  String get outgoingRequestsSubtitle;

  /// No description provided for @setYourLevel.
  ///
  /// In en, this message translates to:
  /// **'Set your tennis level'**
  String get setYourLevel;

  /// No description provided for @setLevelToFindPlayers.
  ///
  /// In en, this message translates to:
  /// **'Go back and select your level to find players'**
  String get setLevelToFindPlayers;

  /// No description provided for @tryChangingAvailability.
  ///
  /// In en, this message translates to:
  /// **'Try changing your availability or check later'**
  String get tryChangingAvailability;

  /// No description provided for @setAvailabilityToFindPlayers.
  ///
  /// In en, this message translates to:
  /// **'Set availability to find players'**
  String get setAvailabilityToFindPlayers;

  /// No description provided for @playMatchesToSeeHistory.
  ///
  /// In en, this message translates to:
  /// **'Play some matches to see them here 🎾'**
  String get playMatchesToSeeHistory;

  /// No description provided for @requested.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get requested;

  /// No description provided for @sentYouRequestBadge.
  ///
  /// In en, this message translates to:
  /// **'Sent you a request'**
  String get sentYouRequestBadge;

  /// No description provided for @tapToRespond.
  ///
  /// In en, this message translates to:
  /// **'Tap to respond'**
  String get tapToRespond;

  /// No description provided for @invalidUserData.
  ///
  /// In en, this message translates to:
  /// **'Invalid user data'**
  String get invalidUserData;

  /// No description provided for @availableLabel.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get availableLabel;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @result.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get result;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @headToHead.
  ///
  /// In en, this message translates to:
  /// **'Head-to-Head'**
  String get headToHead;

  /// No description provided for @errorPrefix.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorPrefix;

  /// No description provided for @wantsToPlayMatch.
  ///
  /// In en, this message translates to:
  /// **'Wants to play a match'**
  String get wantsToPlayMatch;

  /// No description provided for @notificationsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTooltip;

  /// No description provided for @noNewNotifications.
  ///
  /// In en, this message translates to:
  /// **'No new notifications'**
  String get noNewNotifications;

  /// No description provided for @notificationIncomingRequest.
  ///
  /// In en, this message translates to:
  /// **'{name} wants to play a match'**
  String notificationIncomingRequest(Object name);

  /// No description provided for @notificationDoublesLinked.
  ///
  /// In en, this message translates to:
  /// **'{name} added you to a doubles match'**
  String notificationDoublesLinked(Object name);

  /// No description provided for @addProfilePhoto.
  ///
  /// In en, this message translates to:
  /// **'Add a profile photo'**
  String get addProfilePhoto;

  /// No description provided for @profilePhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Players are more likely to accept requests from people they can see.'**
  String get profilePhotoHint;

  /// No description provided for @photoReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Add your profile photo'**
  String get photoReminderTitle;

  /// No description provided for @photoReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Players are more likely to accept a request when they can see your face.'**
  String get photoReminderBody;

  /// No description provided for @photoReminderAdd.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get photoReminderAdd;

  /// No description provided for @photoReminderLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get photoReminderLater;

  /// No description provided for @photoReminderHasPhoto.
  ///
  /// In en, this message translates to:
  /// **'My current photo is fine'**
  String get photoReminderHasPhoto;

  /// No description provided for @staleDidYouPlay.
  ///
  /// In en, this message translates to:
  /// **'Did you play this match?'**
  String get staleDidYouPlay;

  /// No description provided for @staleLogResult.
  ///
  /// In en, this message translates to:
  /// **'Log result'**
  String get staleLogResult;

  /// No description provided for @staleCancelMatch.
  ///
  /// In en, this message translates to:
  /// **'Cancel match'**
  String get staleCancelMatch;

  /// No description provided for @staleAutoCancelNotice.
  ///
  /// In en, this message translates to:
  /// **'Your match with {name} was cancelled due to inactivity'**
  String staleAutoCancelNotice(Object name);

  /// No description provided for @profileCardSetAvailability.
  ///
  /// In en, this message translates to:
  /// **'Tap to set your availability'**
  String get profileCardSetAvailability;

  /// No description provided for @profileCardTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit your level and availability'**
  String get profileCardTipTitle;

  /// No description provided for @profileCardTipBody.
  ///
  /// In en, this message translates to:
  /// **'Tap your profile card any time to change your level or the days you can play.'**
  String get profileCardTipBody;

  /// No description provided for @profileCardTipGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get profileCardTipGotIt;

  /// No description provided for @notificationRequestAccepted.
  ///
  /// In en, this message translates to:
  /// **'{name} accepted your match request'**
  String notificationRequestAccepted(Object name);

  /// No description provided for @notificationRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'{name} declined your match request'**
  String notificationRequestRejected(Object name);

  /// No description provided for @unmatchConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to unmatch? This will remove the chat.'**
  String get unmatchConfirmation;

  /// No description provided for @unmatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Unmatch?'**
  String get unmatchTitle;

  /// No description provided for @unmatch.
  ///
  /// In en, this message translates to:
  /// **'Unmatch'**
  String get unmatch;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @myMatchesTitle.
  ///
  /// In en, this message translates to:
  /// **'My Scheduled Matches'**
  String get myMatchesTitle;

  /// No description provided for @failedToLoadMatches.
  ///
  /// In en, this message translates to:
  /// **'Failed to load matches'**
  String get failedToLoadMatches;

  /// No description provided for @refreshOrTryLater.
  ///
  /// In en, this message translates to:
  /// **'Try refreshing or check again later'**
  String get refreshOrTryLater;

  /// No description provided for @startByFindingPlayer.
  ///
  /// In en, this message translates to:
  /// **'Start by finding a player to play with 🎾'**
  String get startByFindingPlayer;

  /// No description provided for @failedToLoadOpponent.
  ///
  /// In en, this message translates to:
  /// **'Failed to load opponent'**
  String get failedToLoadOpponent;

  /// No description provided for @matchActive.
  ///
  /// In en, this message translates to:
  /// **'Match active'**
  String get matchActive;

  /// No description provided for @matchDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Match Details'**
  String get matchDetailsTitle;

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLabel;

  /// No description provided for @createdAtLabel.
  ///
  /// In en, this message translates to:
  /// **'Created at'**
  String get createdAtLabel;

  /// No description provided for @openChat.
  ///
  /// In en, this message translates to:
  /// **'Open Chat'**
  String get openChat;

  /// No description provided for @addMatchResult.
  ///
  /// In en, this message translates to:
  /// **'Add Match Result'**
  String get addMatchResult;

  /// No description provided for @matchResult.
  ///
  /// In en, this message translates to:
  /// **'Match Result'**
  String get matchResult;

  /// No description provided for @locationLabel.
  ///
  /// In en, this message translates to:
  /// **'Tennis court'**
  String get locationLabel;

  /// No description provided for @durationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get durationLabel;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minutesShort;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @typeMessage.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get typeMessage;

  /// No description provided for @isTyping.
  ///
  /// In en, this message translates to:
  /// **'{name} is typing...'**
  String isTyping(Object name);

  /// No description provided for @addMatchResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Match Result'**
  String get addMatchResultTitle;

  /// No description provided for @useOfficialScoring.
  ///
  /// In en, this message translates to:
  /// **'Use official tennis scoring'**
  String get useOfficialScoring;

  /// No description provided for @sets.
  ///
  /// In en, this message translates to:
  /// **'Match Result'**
  String get sets;

  /// No description provided for @addSet.
  ///
  /// In en, this message translates to:
  /// **'+ Add Set'**
  String get addSet;

  /// No description provided for @selectMatchDate.
  ///
  /// In en, this message translates to:
  /// **'Select match date'**
  String get selectMatchDate;

  /// No description provided for @matchDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Match Date: {date}'**
  String matchDateLabel(Object date);

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes)'**
  String get durationMinutes;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Tennis court'**
  String get location;

  /// No description provided for @locationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Club Los Cerezos'**
  String get locationHint;

  /// No description provided for @saveResult.
  ///
  /// In en, this message translates to:
  /// **'Save Result'**
  String get saveResult;

  /// No description provided for @profileUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get profileUpdatedSuccessfully;

  /// No description provided for @setScoresZeroError.
  ///
  /// In en, this message translates to:
  /// **'Set scores cannot both be zero.'**
  String get setScoresZeroError;

  /// No description provided for @invalidSetScore.
  ///
  /// In en, this message translates to:
  /// **'Invalid tennis set score.'**
  String get invalidSetScore;

  /// No description provided for @addAtLeastOneSet.
  ///
  /// In en, this message translates to:
  /// **'Add at least one set.'**
  String get addAtLeastOneSet;

  /// No description provided for @mustHaveWinner.
  ///
  /// In en, this message translates to:
  /// **'There must be a winner.'**
  String get mustHaveWinner;

  /// No description provided for @enterDuration.
  ///
  /// In en, this message translates to:
  /// **'Enter match duration.'**
  String get enterDuration;

  /// No description provided for @enterLocation.
  ///
  /// In en, this message translates to:
  /// **'Enter match location.'**
  String get enterLocation;

  /// No description provided for @selectDateError.
  ///
  /// In en, this message translates to:
  /// **'Select match date.'**
  String get selectDateError;

  /// No description provided for @matchCompleted.
  ///
  /// In en, this message translates to:
  /// **'Match completed 🎾'**
  String get matchCompleted;

  /// No description provided for @playerStatisticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Player Statistics'**
  String get playerStatisticsTitle;

  /// No description provided for @noStatsYet.
  ///
  /// In en, this message translates to:
  /// **'No stats yet'**
  String get noStatsYet;

  /// No description provided for @playFirstMatchStats.
  ///
  /// In en, this message translates to:
  /// **'Play your first match to see your statistics 🎾'**
  String get playFirstMatchStats;

  /// No description provided for @matchesPlayed.
  ///
  /// In en, this message translates to:
  /// **'Matches Played'**
  String get matchesPlayed;

  /// No description provided for @wins.
  ///
  /// In en, this message translates to:
  /// **'Wins'**
  String get wins;

  /// No description provided for @losses.
  ///
  /// In en, this message translates to:
  /// **'Losses'**
  String get losses;

  /// No description provided for @winRate.
  ///
  /// In en, this message translates to:
  /// **'Win Rate'**
  String get winRate;

  /// No description provided for @totalSetsWon.
  ///
  /// In en, this message translates to:
  /// **'Total Sets Won'**
  String get totalSetsWon;

  /// No description provided for @totalSetsLost.
  ///
  /// In en, this message translates to:
  /// **'Total Sets Lost'**
  String get totalSetsLost;

  /// No description provided for @totalTiebreaksWon.
  ///
  /// In en, this message translates to:
  /// **'Tiebreaks Won'**
  String get totalTiebreaksWon;

  /// No description provided for @totalTiebreaksLost.
  ///
  /// In en, this message translates to:
  /// **'Tiebreaks Lost'**
  String get totalTiebreaksLost;

  /// No description provided for @averageMatchDuration.
  ///
  /// In en, this message translates to:
  /// **'Average Match Duration'**
  String get averageMatchDuration;

  /// No description provided for @failedToLoadStats.
  ///
  /// In en, this message translates to:
  /// **'Failed to load stats'**
  String get failedToLoadStats;

  /// No description provided for @failedToOpenFeedbackForm.
  ///
  /// In en, this message translates to:
  /// **'Could not open feedback form'**
  String get failedToOpenFeedbackForm;

  /// No description provided for @failedToSaveResult.
  ///
  /// In en, this message translates to:
  /// **'Failed to save result'**
  String get failedToSaveResult;

  /// No description provided for @matchDeleted.
  ///
  /// In en, this message translates to:
  /// **'Match successfully deleted'**
  String get matchDeleted;

  /// No description provided for @matchNoLongerAvailable.
  ///
  /// In en, this message translates to:
  /// **'The match is no longer available.'**
  String get matchNoLongerAvailable;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @opponentAcceptedDeletion.
  ///
  /// In en, this message translates to:
  /// **'Your opponent accepted the deletion request.'**
  String get opponentAcceptedDeletion;

  /// No description provided for @opponentRejectedDeletion.
  ///
  /// In en, this message translates to:
  /// **'Your opponent rejected the deletion request.'**
  String get opponentRejectedDeletion;

  /// No description provided for @youAcceptedDeletion.
  ///
  /// In en, this message translates to:
  /// **'You accepted the deletion request'**
  String get youAcceptedDeletion;

  /// No description provided for @youRejectedDeletion.
  ///
  /// In en, this message translates to:
  /// **'You rejected the deletion request'**
  String get youRejectedDeletion;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @win.
  ///
  /// In en, this message translates to:
  /// **'WIN'**
  String get win;

  /// No description provided for @loss.
  ///
  /// In en, this message translates to:
  /// **'LOSS'**
  String get loss;

  /// No description provided for @deleteMatch.
  ///
  /// In en, this message translates to:
  /// **'Delete Match'**
  String get deleteMatch;

  /// No description provided for @deleteMatchQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete match?'**
  String get deleteMatchQuestion;

  /// No description provided for @deleteMatchConfirmation.
  ///
  /// In en, this message translates to:
  /// **'This will request deletion.'**
  String get deleteMatchConfirmation;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @waitingOpponentApproval.
  ///
  /// In en, this message translates to:
  /// **'Waiting for opponent approval...'**
  String get waitingOpponentApproval;

  /// No description provided for @opponentRequestedDeletion.
  ///
  /// In en, this message translates to:
  /// **'Opponent requested match deletion'**
  String get opponentRequestedDeletion;

  /// No description provided for @deletionAccepted.
  ///
  /// In en, this message translates to:
  /// **'Deletion request accepted'**
  String get deletionAccepted;

  /// No description provided for @deletionRejected.
  ///
  /// In en, this message translates to:
  /// **'Deletion request was rejected'**
  String get deletionRejected;

  /// No description provided for @deletionAcceptedWaiting.
  ///
  /// In en, this message translates to:
  /// **'Deletion request accepted. Waiting for requester confirmation.'**
  String get deletionAcceptedWaiting;

  /// No description provided for @setLabel.
  ///
  /// In en, this message translates to:
  /// **'Set {number}'**
  String setLabel(Object number);

  /// No description provided for @tiebreakEntryLabel.
  ///
  /// In en, this message translates to:
  /// **'Tie-break {number}'**
  String tiebreakEntryLabel(Object number);

  /// No description provided for @tiebreakOnlyScoring.
  ///
  /// In en, this message translates to:
  /// **'Tie-breaks'**
  String get tiebreakOnlyScoring;

  /// No description provided for @tiebreakOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'Each entry is a single tiebreak, not a full set — pick this when you\'re just playing quick tiebreaks instead of a full match.'**
  String get tiebreakOnlyHint;

  /// No description provided for @shortSetScoring.
  ///
  /// In en, this message translates to:
  /// **'Short set'**
  String get shortSetScoring;

  /// No description provided for @shortSetHint.
  ///
  /// In en, this message translates to:
  /// **'Best of 2 sets to 4 games, win by 2 — a tiebreak decides a set at 3-3 (recorded as 4-3). If the sets are split 1-1, a super tie-break to 10 (win by 2) decides the match.'**
  String get shortSetHint;

  /// No description provided for @superTiebreakLabel.
  ///
  /// In en, this message translates to:
  /// **'Super Tie-break'**
  String get superTiebreakLabel;

  /// No description provided for @officialSuperTiebreakOption.
  ///
  /// In en, this message translates to:
  /// **'Decide with a super tie-break'**
  String get officialSuperTiebreakOption;

  /// No description provided for @officialSuperTiebreakOptionHint.
  ///
  /// In en, this message translates to:
  /// **'If the sets split 1-1, play a super tie-break to 10 (win by 2) instead of a 3rd set.'**
  String get officialSuperTiebreakOptionHint;

  /// No description provided for @matchResultSentence.
  ///
  /// In en, this message translates to:
  /// **'{winnerName} defeated {loserName}'**
  String matchResultSentence(Object winnerName, Object loserName);

  /// No description provided for @matchResultSentenceDoubles.
  ///
  /// In en, this message translates to:
  /// **'{winnerName} defeated {loserName}'**
  String matchResultSentenceDoubles(Object winnerName, Object loserName);

  /// No description provided for @completeProfile.
  ///
  /// In en, this message translates to:
  /// **'Complete Profile'**
  String get completeProfile;

  /// No description provided for @selectBirthdate.
  ///
  /// In en, this message translates to:
  /// **'Select birthdate'**
  String get selectBirthdate;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @cityOfResidence.
  ///
  /// In en, this message translates to:
  /// **'City of residence'**
  String get cityOfResidence;

  /// No description provided for @countryOfResidence.
  ///
  /// In en, this message translates to:
  /// **'Country of residence'**
  String get countryOfResidence;

  /// No description provided for @cityHint.
  ///
  /// In en, this message translates to:
  /// **'Start typing and pick your city'**
  String get cityHint;

  /// No description provided for @cityUseAnyway.
  ///
  /// In en, this message translates to:
  /// **'Use \"{city}\" anyway'**
  String cityUseAnyway(String city);

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get requiredField;

  /// No description provided for @selectAvailability.
  ///
  /// In en, this message translates to:
  /// **'Select your availability'**
  String get selectAvailability;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @logMatchCard.
  ///
  /// In en, this message translates to:
  /// **'Log Singles Match'**
  String get logMatchCard;

  /// No description provided for @logMatch.
  ///
  /// In en, this message translates to:
  /// **'Log a Match'**
  String get logMatch;

  /// No description provided for @logMatchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Record a match against any opponent'**
  String get logMatchSubtitle;

  /// No description provided for @guestOpponentName.
  ///
  /// In en, this message translates to:
  /// **'Opponent\'s name'**
  String get guestOpponentName;

  /// No description provided for @guestOpponentPhone.
  ///
  /// In en, this message translates to:
  /// **'Opponent\'s WhatsApp number (optional)'**
  String get guestOpponentPhone;

  /// No description provided for @guestMatchSaved.
  ///
  /// In en, this message translates to:
  /// **'Match saved successfully 🎾'**
  String get guestMatchSaved;

  /// No description provided for @failedToSaveGuestMatch.
  ///
  /// In en, this message translates to:
  /// **'Failed to save match'**
  String get failedToSaveGuestMatch;

  /// No description provided for @shareViaWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Share via WhatsApp'**
  String get shareViaWhatsApp;

  /// No description provided for @skipSharing.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipSharing;

  /// No description provided for @shareMatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Share result with opponent?'**
  String get shareMatchTitle;

  /// No description provided for @shareMatchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send this result via WhatsApp and invite your opponent to join Tennis Match'**
  String get shareMatchSubtitle;

  /// No description provided for @whatsappNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp is not installed on this device'**
  String get whatsappNotInstalled;

  /// No description provided for @phoneNumberHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. +1 234 567 8900'**
  String get phoneNumberHint;

  /// No description provided for @phoneNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number (for match claims)'**
  String get phoneNumberLabel;

  /// No description provided for @phoneNumberSaved.
  ///
  /// In en, this message translates to:
  /// **'Phone number saved'**
  String get phoneNumberSaved;

  /// No description provided for @guestOpponent.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guestOpponent;

  /// No description provided for @claimedMatchesMerged.
  ///
  /// In en, this message translates to:
  /// **'Your past match results have been linked to your account 🎾'**
  String get claimedMatchesMerged;

  /// No description provided for @yourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Your phone number'**
  String get yourPhoneNumber;

  /// No description provided for @phoneOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Used to link matches logged by opponents'**
  String get phoneOptionalHint;

  /// No description provided for @invalidPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number with country code'**
  String get invalidPhoneNumber;

  /// No description provided for @guestMatchBadge.
  ///
  /// In en, this message translates to:
  /// **'GUEST'**
  String get guestMatchBadge;

  /// No description provided for @vsLabel.
  ///
  /// In en, this message translates to:
  /// **'vs'**
  String get vsLabel;

  /// No description provided for @opponentLabel.
  ///
  /// In en, this message translates to:
  /// **'Opponent'**
  String get opponentLabel;

  /// No description provided for @whatsappMessageTemplate.
  ///
  /// In en, this message translates to:
  /// **'Hi {opponentName}! 🎾 We just played a tennis match and I recorded the result on Tennis Match:\n\n{playerName} vs {opponentName}\nScore: {score}\nLocation: {location}\nDate: {date}\n\nDownload Tennis Match to save your stats and track your matches too!\n{appLink}\n\nSee you on the court! 🎾'**
  String whatsappMessageTemplate(
    Object opponentName,
    Object playerName,
    Object score,
    Object location,
    Object date,
    Object appLink,
  );

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get nameLabel;

  /// No description provided for @deleteGuestMatchConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this match? This action cannot be undone.'**
  String get deleteGuestMatchConfirmation;

  /// No description provided for @tiebreakLabel.
  ///
  /// In en, this message translates to:
  /// **'Tiebreak score'**
  String get tiebreakLabel;

  /// No description provided for @tiebreakPointsLabel.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get tiebreakPointsLabel;

  /// No description provided for @enterTiebreakScore.
  ///
  /// In en, this message translates to:
  /// **'Please enter the tiebreak score.'**
  String get enterTiebreakScore;

  /// No description provided for @invalidTiebreakScore.
  ///
  /// In en, this message translates to:
  /// **'Invalid tiebreak score. Winner must reach at least 7, win by 2.'**
  String get invalidTiebreakScore;

  /// No description provided for @invalidShortSetScore.
  ///
  /// In en, this message translates to:
  /// **'Invalid short set score. Winner must reach 4 games, win by 2 (or 4-3 with a tiebreak).'**
  String get invalidShortSetScore;

  /// No description provided for @invalidSuperTiebreakScore.
  ///
  /// In en, this message translates to:
  /// **'Invalid super tie-break score. Winner must reach at least 10 points, win by 2.'**
  String get invalidSuperTiebreakScore;

  /// No description provided for @tiebreakWinnerMismatch.
  ///
  /// In en, this message translates to:
  /// **'Tiebreak winner must match set winner.'**
  String get tiebreakWinnerMismatch;

  /// No description provided for @logDoubles.
  ///
  /// In en, this message translates to:
  /// **'Log Doubles Match'**
  String get logDoubles;

  /// No description provided for @logDoublesMatch.
  ///
  /// In en, this message translates to:
  /// **'Log a Doubles Match'**
  String get logDoublesMatch;

  /// No description provided for @team1.
  ///
  /// In en, this message translates to:
  /// **'Your Team'**
  String get team1;

  /// No description provided for @team2.
  ///
  /// In en, this message translates to:
  /// **'Opponent Team'**
  String get team2;

  /// No description provided for @yourPartner.
  ///
  /// In en, this message translates to:
  /// **'Your partner\'s name'**
  String get yourPartner;

  /// No description provided for @opponent1.
  ///
  /// In en, this message translates to:
  /// **'Opponent 1 name'**
  String get opponent1;

  /// No description provided for @opponent2.
  ///
  /// In en, this message translates to:
  /// **'Opponent 2 name'**
  String get opponent2;

  /// No description provided for @singles.
  ///
  /// In en, this message translates to:
  /// **'Singles'**
  String get singles;

  /// No description provided for @doubles.
  ///
  /// In en, this message translates to:
  /// **'Doubles'**
  String get doubles;

  /// No description provided for @doublesMatchSaved.
  ///
  /// In en, this message translates to:
  /// **'Doubles match saved 🎾'**
  String get doublesMatchSaved;

  /// No description provided for @failedToSaveDoublesMatch.
  ///
  /// In en, this message translates to:
  /// **'Failed to save doubles match'**
  String get failedToSaveDoublesMatch;

  /// No description provided for @team1Won.
  ///
  /// In en, this message translates to:
  /// **'Your team won'**
  String get team1Won;

  /// No description provided for @team2Won.
  ///
  /// In en, this message translates to:
  /// **'Opponent team won'**
  String get team2Won;

  /// No description provided for @winnerTeam.
  ///
  /// In en, this message translates to:
  /// **'Winner'**
  String get winnerTeam;

  /// No description provided for @doublesResult.
  ///
  /// In en, this message translates to:
  /// **'Doubles Result'**
  String get doublesResult;

  /// No description provided for @noDoublesHistory.
  ///
  /// In en, this message translates to:
  /// **'No doubles matches yet'**
  String get noDoublesHistory;

  /// No description provided for @playDoublesToSeeHistory.
  ///
  /// In en, this message translates to:
  /// **'Log a doubles match to see it here 🎾'**
  String get playDoublesToSeeHistory;

  /// No description provided for @noDoublesStats.
  ///
  /// In en, this message translates to:
  /// **'No doubles stats yet'**
  String get noDoublesStats;

  /// No description provided for @playFirstDoublesMatch.
  ///
  /// In en, this message translates to:
  /// **'Log your first doubles match to see your statistics 🎾'**
  String get playFirstDoublesMatch;

  /// No description provided for @doublesMatchesPlayed.
  ///
  /// In en, this message translates to:
  /// **'Doubles Played'**
  String get doublesMatchesPlayed;

  /// No description provided for @doublesWins.
  ///
  /// In en, this message translates to:
  /// **'Doubles Wins'**
  String get doublesWins;

  /// No description provided for @doublesLosses.
  ///
  /// In en, this message translates to:
  /// **'Doubles Losses'**
  String get doublesLosses;

  /// No description provided for @doublesWinRate.
  ///
  /// In en, this message translates to:
  /// **'Doubles Win Rate'**
  String get doublesWinRate;

  /// No description provided for @doublesSetsWon.
  ///
  /// In en, this message translates to:
  /// **'Sets Won'**
  String get doublesSetsWon;

  /// No description provided for @doublesSetsLost.
  ///
  /// In en, this message translates to:
  /// **'Sets Lost'**
  String get doublesSetsLost;

  /// No description provided for @doublesTiebreaksWon.
  ///
  /// In en, this message translates to:
  /// **'Tiebreaks Won'**
  String get doublesTiebreaksWon;

  /// No description provided for @doublesTiebreaksLost.
  ///
  /// In en, this message translates to:
  /// **'Tiebreaks Lost'**
  String get doublesTiebreaksLost;

  /// No description provided for @doublesAvgDuration.
  ///
  /// In en, this message translates to:
  /// **'Average Duration'**
  String get doublesAvgDuration;

  /// No description provided for @statsResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get statsResultsTitle;

  /// No description provided for @statsSetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get statsSetsTitle;

  /// No description provided for @statsTiebreaksTitle.
  ///
  /// In en, this message translates to:
  /// **'Tiebreaks'**
  String get statsTiebreaksTitle;

  /// No description provided for @statsActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Matches per month'**
  String get statsActivityTitle;

  /// No description provided for @statsMatchesPerMonthSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Last 6 months'**
  String get statsMatchesPerMonthSubtitle;

  /// No description provided for @currentStreakTitle.
  ///
  /// In en, this message translates to:
  /// **'Current Streak'**
  String get currentStreakTitle;

  /// No description provided for @winStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1-match win streak} other{{count}-match win streak}}'**
  String winStreakLabel(int count);

  /// No description provided for @lossStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1-match losing streak} other{{count}-match losing streak}}'**
  String lossStreakLabel(int count);

  /// No description provided for @noActiveStreak.
  ///
  /// In en, this message translates to:
  /// **'No active streak'**
  String get noActiveStreak;

  /// No description provided for @featureRecord.
  ///
  /// In en, this message translates to:
  /// **'Record singles and doubles matches'**
  String get featureRecord;

  /// No description provided for @allowTie.
  ///
  /// In en, this message translates to:
  /// **'Allow tie result'**
  String get allowTie;

  /// No description provided for @tieMatchLabel.
  ///
  /// In en, this message translates to:
  /// **'TIE'**
  String get tieMatchLabel;

  /// No description provided for @matchEndedAsTie.
  ///
  /// In en, this message translates to:
  /// **'This match ended as a tie'**
  String get matchEndedAsTie;

  /// No description provided for @tieTooltip.
  ///
  /// In en, this message translates to:
  /// **'Check this if the match ended without a winner (e.g. time ran out or both players won equal sets)'**
  String get tieTooltip;

  /// No description provided for @ties.
  ///
  /// In en, this message translates to:
  /// **'Ties'**
  String get ties;

  /// No description provided for @scheduleMatch.
  ///
  /// In en, this message translates to:
  /// **'Schedule Match'**
  String get scheduleMatch;

  /// No description provided for @scheduleMatchDate.
  ///
  /// In en, this message translates to:
  /// **'Schedule a date for this match'**
  String get scheduleMatchDate;

  /// No description provided for @scheduledFor.
  ///
  /// In en, this message translates to:
  /// **'Scheduled for'**
  String get scheduledFor;

  /// No description provided for @changeSchedule.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeSchedule;

  /// No description provided for @cancelSchedule.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get cancelSchedule;

  /// No description provided for @matchScheduledConfirm.
  ///
  /// In en, this message translates to:
  /// **'Match scheduled!'**
  String get matchScheduledConfirm;

  /// No description provided for @matchReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'🎾 Match Reminder'**
  String get matchReminderTitle;

  /// No description provided for @matchReminder24hBody.
  ///
  /// In en, this message translates to:
  /// **'Your match with {opponent} is tomorrow!'**
  String matchReminder24hBody(String opponent);

  /// No description provided for @matchReminder1hBody.
  ///
  /// In en, this message translates to:
  /// **'Your match with {opponent} starts in 1 hour!'**
  String matchReminder1hBody(String opponent);

  /// No description provided for @scheduleMaxDaysError.
  ///
  /// In en, this message translates to:
  /// **'You can only schedule up to 7 days ahead'**
  String get scheduleMaxDaysError;

  /// No description provided for @schedulePastError.
  ///
  /// In en, this message translates to:
  /// **'Please select a future date and time'**
  String get schedulePastError;

  /// No description provided for @themeSelector.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeSelector;

  /// No description provided for @matchNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Match Notes'**
  String get matchNotesLabel;

  /// No description provided for @matchNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Add any additional comments about this match (optional)'**
  String get matchNotesHint;

  /// No description provided for @matchNotesSection.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get matchNotesSection;

  /// No description provided for @requestExpired.
  ///
  /// In en, this message translates to:
  /// **'Request expired'**
  String get requestExpired;

  /// No description provided for @requestExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'🎾 Match Request Expired'**
  String get requestExpiredTitle;

  /// No description provided for @requestExpiredBody.
  ///
  /// In en, this message translates to:
  /// **'Your match request to {opponent} has expired after 2 days'**
  String requestExpiredBody(String opponent);

  /// No description provided for @themeDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get themeDefault;

  /// No description provided for @themeHardCourt1.
  ///
  /// In en, this message translates to:
  /// **'Hard court 1'**
  String get themeHardCourt1;

  /// No description provided for @themeClay.
  ///
  /// In en, this message translates to:
  /// **'Clay'**
  String get themeClay;

  /// No description provided for @themeGrass.
  ///
  /// In en, this message translates to:
  /// **'Grass'**
  String get themeGrass;

  /// No description provided for @themeHardCourt2.
  ///
  /// In en, this message translates to:
  /// **'Hard court 2'**
  String get themeHardCourt2;

  /// No description provided for @filterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter matches'**
  String get filterTitle;

  /// No description provided for @filterClear.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get filterClear;

  /// No description provided for @filterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply filters'**
  String get filterApply;

  /// No description provided for @filterByName.
  ///
  /// In en, this message translates to:
  /// **'By opponent name'**
  String get filterByName;

  /// No description provided for @filterNameHint.
  ///
  /// In en, this message translates to:
  /// **'Search opponent...'**
  String get filterNameHint;

  /// No description provided for @filterByResult.
  ///
  /// In en, this message translates to:
  /// **'By result'**
  String get filterByResult;

  /// No description provided for @filterByType.
  ///
  /// In en, this message translates to:
  /// **'By match type'**
  String get filterByType;

  /// No description provided for @filterGuest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get filterGuest;

  /// No description provided for @filterByDate.
  ///
  /// In en, this message translates to:
  /// **'By date'**
  String get filterByDate;

  /// No description provided for @filterThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get filterThisMonth;

  /// No description provided for @filterLast3Months.
  ///
  /// In en, this message translates to:
  /// **'Last 3 months'**
  String get filterLast3Months;

  /// No description provided for @filterRegistered.
  ///
  /// In en, this message translates to:
  /// **'Registered'**
  String get filterRegistered;

  /// No description provided for @uploadingPhoto.
  ///
  /// In en, this message translates to:
  /// **'Uploading photo...'**
  String get uploadingPhoto;

  /// No description provided for @photoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile photo updated!'**
  String get photoUpdated;

  /// No description provided for @photoUploadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload photo. Please try again.'**
  String get photoUploadError;

  /// No description provided for @tapToChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Tap to change photo'**
  String get tapToChangePhoto;

  /// No description provided for @filterMyCity.
  ///
  /// In en, this message translates to:
  /// **'My city'**
  String get filterMyCity;

  /// No description provided for @filterAllCities.
  ///
  /// In en, this message translates to:
  /// **'All cities'**
  String get filterAllCities;

  /// No description provided for @cityFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Showing players in {city}'**
  String cityFilterHint(String city);

  /// No description provided for @noCitySet.
  ///
  /// In en, this message translates to:
  /// **'Set your city in your profile to filter by location'**
  String get noCitySet;

  /// No description provided for @termsAcceptText.
  ///
  /// In en, this message translates to:
  /// **'I have read and accept the '**
  String get termsAcceptText;

  /// No description provided for @privacyPolicyLink.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyLink;

  /// No description provided for @scoringModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Scoring format'**
  String get scoringModeLabel;

  /// No description provided for @officialScoring.
  ///
  /// In en, this message translates to:
  /// **'Official'**
  String get officialScoring;

  /// No description provided for @proSetScoring.
  ///
  /// In en, this message translates to:
  /// **'Pro-set (8 games)'**
  String get proSetScoring;

  /// No description provided for @openScoring.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openScoring;

  /// No description provided for @proSetHint.
  ///
  /// In en, this message translates to:
  /// **'Single set to 8 games, tiebreak at 7-7. Match ends after this one set.'**
  String get proSetHint;

  /// No description provided for @invalidProSetScore.
  ///
  /// In en, this message translates to:
  /// **'Invalid pro-set score. Must reach 8 games (win by 2) or use a 7-7 tiebreak.'**
  String get invalidProSetScore;

  /// No description provided for @matchesPlayedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No matches played yet} =1{1 match played} other{{count} matches played}}'**
  String matchesPlayedCount(int count);

  /// No description provided for @completeRequiredFields.
  ///
  /// In en, this message translates to:
  /// **'Please complete all required fields'**
  String get completeRequiredFields;

  /// No description provided for @matchScheduledWithReminders.
  ///
  /// In en, this message translates to:
  /// **'Match scheduled! 🎾 Reminders will be sent 24h and 1h before the match.'**
  String get matchScheduledWithReminders;

  /// No description provided for @remindersWillBeSent.
  ///
  /// In en, this message translates to:
  /// **'🔔 Reminders will be sent 24h and 1h before the match'**
  String get remindersWillBeSent;

  /// No description provided for @safetyTipMessage.
  ///
  /// In en, this message translates to:
  /// **'🎾 Safety tip: If this is your first time meeting this player, arrange to meet at the tennis court — a public, well-known location.'**
  String get safetyTipMessage;

  /// No description provided for @rateOpponentButton.
  ///
  /// In en, this message translates to:
  /// **'Rate opponent'**
  String get rateOpponentButton;

  /// No description provided for @rateOpponentDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate this match'**
  String get rateOpponentDialogTitle;

  /// No description provided for @opponentNoShowLabel.
  ///
  /// In en, this message translates to:
  /// **'This player didn\'t show up'**
  String get opponentNoShowLabel;

  /// No description provided for @ratingSubmittedStars.
  ///
  /// In en, this message translates to:
  /// **'You rated this match {stars}/5 ⭐'**
  String ratingSubmittedStars(Object stars);

  /// No description provided for @ratingSubmittedNoShow.
  ///
  /// In en, this message translates to:
  /// **'You reported a no-show for this match'**
  String get ratingSubmittedNoShow;

  /// No description provided for @ratingsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 rating} other{{count} ratings}}'**
  String ratingsCount(int count);

  /// No description provided for @noShowsReported.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 no-show reported} other{{count} no-shows reported}}'**
  String noShowsReported(int count);

  /// No description provided for @eloRatingLabel.
  ///
  /// In en, this message translates to:
  /// **'Ranking score'**
  String get eloRatingLabel;

  /// No description provided for @ratingLabel.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get ratingLabel;

  /// No description provided for @noShowsLabel.
  ///
  /// In en, this message translates to:
  /// **'No-shows'**
  String get noShowsLabel;

  /// No description provided for @notRatedYetBadge.
  ///
  /// In en, this message translates to:
  /// **'Not rated yet'**
  String get notRatedYetBadge;

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @rankingTitle.
  ///
  /// In en, this message translates to:
  /// **'Ranking'**
  String get rankingTitle;

  /// No description provided for @rankingCityHeader.
  ///
  /// In en, this message translates to:
  /// **'Ranking in {city}'**
  String rankingCityHeader(String city);

  /// No description provided for @rankingNoCityTitle.
  ///
  /// In en, this message translates to:
  /// **'No city set'**
  String get rankingNoCityTitle;

  /// No description provided for @rankingNoCitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set your city in your profile to see your local ranking.'**
  String get rankingNoCitySubtitle;

  /// No description provided for @rankingMatchesNeeded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Play 1 more Official or Pro-Set match against a player registered in the app to appear on this ranking} other{Play {count} more Official or Pro-Set matches against players registered in the app to appear on this ranking}}'**
  String rankingMatchesNeeded(int count);

  /// No description provided for @rankingEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No ranking yet'**
  String get rankingEmptyTitle;

  /// No description provided for @rankingEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'No one in this city has played enough rated matches yet. Be the first!'**
  String get rankingEmptySubtitle;

  /// No description provided for @rankingPositionLabel.
  ///
  /// In en, this message translates to:
  /// **'#{position} in {city}'**
  String rankingPositionLabel(int position, String city);

  /// No description provided for @doublesShareMatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Share result with the group?'**
  String get doublesShareMatchTitle;

  /// No description provided for @doublesShareMatchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send this result via WhatsApp and invite your doubles partners to join Tennis Match'**
  String get doublesShareMatchSubtitle;

  /// No description provided for @doublesWhatsappMessageTemplate.
  ///
  /// In en, this message translates to:
  /// **'Hi! 🎾 We just played a doubles tennis match and recorded the result on Tennis Match:\n\n{team1Player1} & {team1Player2}\nvs\n{team2Player1} & {team2Player2}\n\nScore: {score}\nLocation: {location}\nDate: {date}\n\nDownload Tennis Match to save your stats and track your matches too!\n{appLink}\n\nSee you on the court! 🎾'**
  String doublesWhatsappMessageTemplate(
    Object team1Player1,
    Object team1Player2,
    Object team2Player1,
    Object team2Player2,
    Object score,
    Object location,
    Object date,
    Object appLink,
  );

  /// No description provided for @dangerZoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get dangerZoneTitle;

  /// No description provided for @deleteAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get deleteAccountButton;

  /// No description provided for @deleteAccountDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountDialogTitle;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your profile, stats, and sign you out — this cannot be undone. Matches you\'ve already played will remain visible in other players\' history, since that information belongs to them too, but you won\'t be able to recover your own account or data. If you use Tennis Match again later, you\'ll start from zero.'**
  String get deleteAccountWarning;

  /// No description provided for @deleteAccountConfirmWord.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get deleteAccountConfirmWord;

  /// No description provided for @deleteAccountConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'Type {word} to confirm'**
  String deleteAccountConfirmHint(String word);

  /// No description provided for @deleteAccountInProgress.
  ///
  /// In en, this message translates to:
  /// **'Deleting your account…'**
  String get deleteAccountInProgress;

  /// No description provided for @deleteAccountSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted.'**
  String get deleteAccountSuccess;

  /// No description provided for @deleteAccountError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong deleting your account. Please try again.'**
  String get deleteAccountError;

  /// No description provided for @recentActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get recentActivityTitle;

  /// No description provided for @recentActivityCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See what your city has been playing this week'**
  String get recentActivityCardSubtitle;

  /// No description provided for @recentActivityCardSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get recentActivityCardSeeAll;

  /// No description provided for @recentActivityCityHeader.
  ///
  /// In en, this message translates to:
  /// **'This week in {city}'**
  String recentActivityCityHeader(String city);

  /// No description provided for @recentActivityNoCityTitle.
  ///
  /// In en, this message translates to:
  /// **'No city set'**
  String get recentActivityNoCityTitle;

  /// No description provided for @recentActivityNoCitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set your city in your profile to see local match activity.'**
  String get recentActivityNoCitySubtitle;

  /// No description provided for @recentActivityEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No matches yet this week'**
  String get recentActivityEmptyTitle;

  /// No description provided for @recentActivityEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Once players in your city log a match, it\'ll show up here.'**
  String get recentActivityEmptySubtitle;

  /// No description provided for @recentActivityWinnerLine.
  ///
  /// In en, this message translates to:
  /// **'{winner} defeated {loser}'**
  String recentActivityWinnerLine(String winner, String loser);

  /// No description provided for @recentActivityWinnerLineDoubles.
  ///
  /// In en, this message translates to:
  /// **'{winner} defeated {loser}'**
  String recentActivityWinnerLineDoubles(String winner, String loser);

  /// No description provided for @recentActivityTieLine.
  ///
  /// In en, this message translates to:
  /// **'{player1} and {player2} tied'**
  String recentActivityTieLine(String player1, String player2);

  /// No description provided for @daysAgoCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String daysAgoCount(int count);

  /// No description provided for @playersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 player} other{{count} players}}'**
  String playersCount(int count);

  /// No description provided for @notificationDeletionRequest.
  ///
  /// In en, this message translates to:
  /// **'{name} asked to delete a match'**
  String notificationDeletionRequest(String name);

  /// No description provided for @statsByFormatTitle.
  ///
  /// In en, this message translates to:
  /// **'Matches by scoring format'**
  String get statsByFormatTitle;

  /// No description provided for @notYouSwitchAccount.
  ///
  /// In en, this message translates to:
  /// **'Not you? Use a different account'**
  String get notYouSwitchAccount;

  /// No description provided for @switchAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch account?'**
  String get switchAccountTitle;

  /// No description provided for @switchAccountBody.
  ///
  /// In en, this message translates to:
  /// **'You\'ll be signed out and taken back to the login screen so you can choose another account.'**
  String get switchAccountBody;

  /// No description provided for @switchAccountSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {email}'**
  String switchAccountSignedInAs(String email);

  /// No description provided for @levelCo6.
  ///
  /// In en, this message translates to:
  /// **'6th category'**
  String get levelCo6;

  /// No description provided for @levelCo5.
  ///
  /// In en, this message translates to:
  /// **'5th category'**
  String get levelCo5;

  /// No description provided for @levelCo4.
  ///
  /// In en, this message translates to:
  /// **'4th category'**
  String get levelCo4;

  /// No description provided for @levelCo3.
  ///
  /// In en, this message translates to:
  /// **'3rd category'**
  String get levelCo3;

  /// No description provided for @levelCo2.
  ///
  /// In en, this message translates to:
  /// **'2nd category'**
  String get levelCo2;

  /// No description provided for @levelCo6Desc.
  ///
  /// In en, this message translates to:
  /// **'Beginner. Just learning to rally and serve.'**
  String get levelCo6Desc;

  /// No description provided for @levelCo5Desc.
  ///
  /// In en, this message translates to:
  /// **'You know the rules, keep a basic game going and are playing your first tournaments.'**
  String get levelCo5Desc;

  /// No description provided for @levelCo4Desc.
  ///
  /// In en, this message translates to:
  /// **'Intermediate. You keep consistent rallies, serve regularly and are starting to compete.'**
  String get levelCo4Desc;

  /// No description provided for @levelCo3Desc.
  ///
  /// In en, this message translates to:
  /// **'Upper-intermediate. You handle all the strokes, have good tactics and play tournaments often.'**
  String get levelCo3Desc;

  /// No description provided for @levelCo2Desc.
  ///
  /// In en, this message translates to:
  /// **'Advanced club player. The highest amateur category.'**
  String get levelCo2Desc;

  /// No description provided for @levelNtrpLow.
  ///
  /// In en, this message translates to:
  /// **'1.5 or below'**
  String get levelNtrpLow;

  /// No description provided for @levelNtrpHigh.
  ///
  /// In en, this message translates to:
  /// **'5.5 or above'**
  String get levelNtrpHigh;

  /// No description provided for @levelNtrpDesc15.
  ///
  /// In en, this message translates to:
  /// **'Just starting. You are working on getting the ball in play.'**
  String get levelNtrpDesc15;

  /// No description provided for @levelNtrpDesc20.
  ///
  /// In en, this message translates to:
  /// **'You have some on-court experience but still lack consistency and match play.'**
  String get levelNtrpDesc20;

  /// No description provided for @levelNtrpDesc25.
  ///
  /// In en, this message translates to:
  /// **'You can sustain a short rally at a slow pace.'**
  String get levelNtrpDesc25;

  /// No description provided for @levelNtrpDesc30.
  ///
  /// In en, this message translates to:
  /// **'Fairly consistent at medium pace, with little control of direction, depth and power.'**
  String get levelNtrpDesc30;

  /// No description provided for @levelNtrpDesc35.
  ///
  /// In en, this message translates to:
  /// **'More dependable strokes and some direction control, but still make unforced errors.'**
  String get levelNtrpDesc35;

  /// No description provided for @levelNtrpDesc40.
  ///
  /// In en, this message translates to:
  /// **'Dependable strokes, you place the ball and start using spin and variety.'**
  String get levelNtrpDesc40;

  /// No description provided for @levelNtrpDesc45.
  ///
  /// In en, this message translates to:
  /// **'You are starting to control pace and spin and stay consistent under pressure.'**
  String get levelNtrpDesc45;

  /// No description provided for @levelNtrpDesc50.
  ///
  /// In en, this message translates to:
  /// **'Strong, reliable shots and good tactics. Experienced tournament player.'**
  String get levelNtrpDesc50;

  /// No description provided for @levelNtrpDesc55.
  ///
  /// In en, this message translates to:
  /// **'Competitive, tournament-level player.'**
  String get levelNtrpDesc55;

  /// No description provided for @levelPickerHint.
  ///
  /// In en, this message translates to:
  /// **'Not sure? Choose the lower one.'**
  String get levelPickerHint;

  /// No description provided for @levelSuggestedTag.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get levelSuggestedTag;

  /// No description provided for @levelPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your skill level'**
  String get levelPromptTitle;

  /// No description provided for @levelPromptBody.
  ///
  /// In en, this message translates to:
  /// **'We\'ve improved skill levels so you can find players closer to your game. Pick the one that fits you best.'**
  String get levelPromptBody;

  /// No description provided for @levelPromptChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose level'**
  String get levelPromptChoose;

  /// No description provided for @levelFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Skill level'**
  String get levelFilterTitle;

  /// No description provided for @levelFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All levels'**
  String get levelFilterAll;

  /// No description provided for @levelFilterFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get levelFilterFrom;

  /// No description provided for @levelFilterTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get levelFilterTo;

  /// No description provided for @levelFilterClear.
  ///
  /// In en, this message translates to:
  /// **'Clear filter'**
  String get levelFilterClear;

  /// No description provided for @levelFilterHiddenNote.
  ///
  /// In en, this message translates to:
  /// **'Players without a level are hidden while this filter is on.'**
  String get levelFilterHiddenNote;

  /// No description provided for @levelFilterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get levelFilterApply;

  /// No description provided for @linkedMatchNote.
  ///
  /// In en, this message translates to:
  /// **'{name} has 2 days to confirm this match; otherwise it confirms automatically.'**
  String linkedMatchNote(Object name);

  /// No description provided for @linkedOpponentSuggestion.
  ///
  /// In en, this message translates to:
  /// **'{name} is in the app. Link them?'**
  String linkedOpponentSuggestion(Object name);

  /// No description provided for @linkSuggestionYes.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get linkSuggestionYes;

  /// No description provided for @linkSuggestionNo.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get linkSuggestionNo;

  /// No description provided for @sendForConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Send for confirmation'**
  String get sendForConfirmation;

  /// No description provided for @linkedMatchSent.
  ///
  /// In en, this message translates to:
  /// **'Sent! {name} will be asked to confirm the match.'**
  String linkedMatchSent(Object name);

  /// No description provided for @linkedLimitDaily.
  ///
  /// In en, this message translates to:
  /// **'You have too many matches waiting for confirmation or rejected (up to 5). Wait for answers and try again.'**
  String get linkedLimitDaily;

  /// No description provided for @linkedLimitOpponent.
  ///
  /// In en, this message translates to:
  /// **'You already sent {name} a match in the last 24 hours. Wait for their answer or try again tomorrow.'**
  String linkedLimitOpponent(Object name);

  /// No description provided for @linkedConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm match'**
  String get linkedConfirmTitle;

  /// No description provided for @linkedConfirmQuestion.
  ///
  /// In en, this message translates to:
  /// **'{name} logged this match with you. Is it correct?'**
  String linkedConfirmQuestion(Object name);

  /// No description provided for @linkedConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get linkedConfirmButton;

  /// No description provided for @linkedRejectButton.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get linkedRejectButton;

  /// No description provided for @linkedRejectDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject this match?'**
  String get linkedRejectDialogTitle;

  /// No description provided for @linkedRejectDialogBody.
  ///
  /// In en, this message translates to:
  /// **'The other player will be notified and the match won\'t count.'**
  String get linkedRejectDialogBody;

  /// No description provided for @linkedConfirmedSnack.
  ///
  /// In en, this message translates to:
  /// **'Match confirmed'**
  String get linkedConfirmedSnack;

  /// No description provided for @linkedRejectedSnack.
  ///
  /// In en, this message translates to:
  /// **'Match rejected'**
  String get linkedRejectedSnack;

  /// No description provided for @linkedNoLongerPending.
  ///
  /// In en, this message translates to:
  /// **'This match was already answered or withdrawn.'**
  String get linkedNoLongerPending;

  /// No description provided for @linkedAutoConfirmOn.
  ///
  /// In en, this message translates to:
  /// **'Confirms automatically on {date}'**
  String linkedAutoConfirmOn(Object date);

  /// No description provided for @notificationLinkedConfirm.
  ///
  /// In en, this message translates to:
  /// **'{name} logged a match with you — confirm it'**
  String notificationLinkedConfirm(Object name);

  /// No description provided for @notificationLinkedRejected.
  ///
  /// In en, this message translates to:
  /// **'{name} rejected the match you logged'**
  String notificationLinkedRejected(Object name);

  /// No description provided for @awaitingConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Awaiting confirmation'**
  String get awaitingConfirmationTitle;

  /// No description provided for @linkedWithdrawButton.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get linkedWithdrawButton;

  /// No description provided for @linkedWithdrawDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw this match?'**
  String get linkedWithdrawDialogTitle;

  /// No description provided for @linkedWithdrawDialogBody.
  ///
  /// In en, this message translates to:
  /// **'It will be cancelled and won\'t count.'**
  String get linkedWithdrawDialogBody;

  /// No description provided for @linkedLimitPair.
  ///
  /// In en, this message translates to:
  /// **'You can log up to 3 confirmed matches per day with {name}. This keeps the ranking fair. Try again tomorrow.'**
  String linkedLimitPair(Object name);

  /// No description provided for @appTourMenu.
  ///
  /// In en, this message translates to:
  /// **'App tour'**
  String get appTourMenu;

  /// No description provided for @tourSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get tourSkip;

  /// No description provided for @tourBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get tourBack;

  /// No description provided for @tourNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get tourNext;

  /// No description provided for @tourWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Tennis Match!'**
  String get tourWelcomeTitle;

  /// No description provided for @tourWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'A quick tour (about a minute) to show you around. You can skip it at any time.'**
  String get tourWelcomeBody;

  /// No description provided for @tourProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get tourProfileTitle;

  /// No description provided for @tourProfileBody.
  ///
  /// In en, this message translates to:
  /// **'Set your level and availability here so other players can find you. Tap the card to edit them.'**
  String get tourProfileBody;

  /// No description provided for @tourLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Log Match'**
  String get tourLogTitle;

  /// No description provided for @tourLogBody.
  ///
  /// In en, this message translates to:
  /// **'Record your singles or doubles results here, even against players who aren\'t in the app yet.'**
  String get tourLogBody;

  /// No description provided for @tourFindTitle.
  ///
  /// In en, this message translates to:
  /// **'Find Players'**
  String get tourFindTitle;

  /// No description provided for @tourFindBody.
  ///
  /// In en, this message translates to:
  /// **'Search for players in your city, filter by level and send a match request.'**
  String get tourFindBody;

  /// No description provided for @tourRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Match Requests'**
  String get tourRequestsTitle;

  /// No description provided for @tourRequestsBody.
  ///
  /// In en, this message translates to:
  /// **'Accept or reject requests here. The bell at the top lets you know when something new happens.'**
  String get tourRequestsBody;

  /// No description provided for @tourScheduledTitle.
  ///
  /// In en, this message translates to:
  /// **'My Scheduled Matches'**
  String get tourScheduledTitle;

  /// No description provided for @tourScheduledBody.
  ///
  /// In en, this message translates to:
  /// **'Matches you\'ve agreed on live here. Chat with your opponent and log the result after you play.'**
  String get tourScheduledBody;

  /// No description provided for @tourActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'My Activity'**
  String get tourActivityTitle;

  /// No description provided for @tourActivityBody.
  ///
  /// In en, this message translates to:
  /// **'Your match history, stats and achievements.'**
  String get tourActivityBody;

  /// No description provided for @tourRankingTitle.
  ///
  /// In en, this message translates to:
  /// **'Ranking'**
  String get tourRankingTitle;

  /// No description provided for @tourRankingBody.
  ///
  /// In en, this message translates to:
  /// **'The leaderboard for your city. You\'ll appear after playing 5 ranked matches against players registered in the app.'**
  String get tourRankingBody;

  /// No description provided for @tourMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get tourMenuTitle;

  /// No description provided for @tourMenuBody.
  ///
  /// In en, this message translates to:
  /// **'Your profile, feedback, About and Sign out are here. You can replay this tour from this menu at any time.'**
  String get tourMenuBody;

  /// No description provided for @tourFinalTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re all set!'**
  String get tourFinalTitle;

  /// No description provided for @tourFinalBody.
  ///
  /// In en, this message translates to:
  /// **'Find a player near you and play your first match.'**
  String get tourFinalBody;

  /// No description provided for @tourFinalButton.
  ///
  /// In en, this message translates to:
  /// **'Go find your first Tennis Match'**
  String get tourFinalButton;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'A new version of Tennis Match is available. Please update to keep using the app.'**
  String get updateRequiredBody;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get updateNow;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
