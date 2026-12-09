// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Tennis Match';

  @override
  String get loginSubtitle => 'Track every match. Improve every day.';

  @override
  String get featureMatchByLevel => 'Find players at your level';

  @override
  String get featureAvailability => 'Play based on your availability';

  @override
  String get featureChat => 'Chat and coordinate with your opponents';

  @override
  String get loginTitle => 'Tennis Match Login';

  @override
  String get signInWithGoogle => 'Sign in with Google';

  @override
  String get signInWithApple => 'Sign in with Apple';

  @override
  String get userProfileNotFound => 'User profile not found';

  @override
  String get signOutConfirmation => 'Are you sure you want to sign out?';

  @override
  String get findPlayers => 'Find Players';

  @override
  String get myMatches => 'My Scheduled Matches';

  @override
  String get matchHistory => 'Match History';

  @override
  String get myStats => 'My Stats';

  @override
  String get incomingRequests => 'Incoming Match Requests';

  @override
  String get outgoingRequests => 'Outgoing Requests';

  @override
  String get matchRequestsTile => 'Match Requests';

  @override
  String get matchRequestsIncomingTab => 'Incoming';

  @override
  String get matchRequestsOutgoingTab => 'Outgoing';

  @override
  String get logMatchTile => 'Log Match';

  @override
  String get logMatchChooserTitle => 'What kind of match?';

  @override
  String get myActivityTile => 'My Activity';

  @override
  String get myActivityChooserTitle => 'What would you like to see?';

  @override
  String get myProfile => 'My Profile';

  @override
  String get sendFeedback => 'Send Feedback';

  @override
  String get aboutApp => 'About the app';

  @override
  String aboutVersionLabel(String version, String buildNumber) {
    return 'Version $version ($buildNumber)';
  }

  @override
  String get rateUsOnGooglePlay => 'Rate us on Google Play';

  @override
  String get rateUsOnAppStore => 'Rate us on the App Store';

  @override
  String get loggedOutSuccessfully => 'Logged out successfully';

  @override
  String get loginDisclaimer =>
      'We never post anything without your permission.';

  @override
  String get selectLevel => 'Choose level';

  @override
  String get mon => 'Mon';

  @override
  String get tue => 'Tue';

  @override
  String get wed => 'Wed';

  @override
  String get thu => 'Thu';

  @override
  String get fri => 'Fri';

  @override
  String get sat => 'Sat';

  @override
  String get sun => 'Sun';

  @override
  String get monFull => 'Monday';

  @override
  String get tueFull => 'Tuesday';

  @override
  String get wedFull => 'Wednesday';

  @override
  String get thuFull => 'Thursday';

  @override
  String get friFull => 'Friday';

  @override
  String get satFull => 'Saturday';

  @override
  String get sunFull => 'Sunday';

  @override
  String get levelBeginner => 'Beginner';

  @override
  String get levelIntermediate => 'Intermediate';

  @override
  String get levelAdvanced => 'Advanced';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusConfirmed => 'Confirmed';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get age => 'Age';

  @override
  String get accept => 'Accept';

  @override
  String get reject => 'Reject';

  @override
  String get cancel => 'Cancel';

  @override
  String get discardMatchTitle => 'Discard this match?';

  @override
  String get discardMatchMessage =>
      'The score and details you\'ve entered haven\'t been saved yet. If you go back now, they\'ll be lost.';

  @override
  String get discardButton => 'Discard';

  @override
  String get loading => 'Loading...';

  @override
  String get processing => 'Processing...';

  @override
  String get waitingForResponse => 'Waiting for response';

  @override
  String get requestMatch => 'Request Match';

  @override
  String get cancelRequest => 'Cancel Request';

  @override
  String get requestSent => 'Match request sent 🎾';

  @override
  String get requestAlreadySent => 'Match request already sent';

  @override
  String get playAgain => 'Play again';

  @override
  String get recentOpponents => 'Recent opponents';

  @override
  String get achievementsTitle => 'Achievements';

  @override
  String achievementsUnlockedCount(int unlocked, int total) {
    return '$unlocked of $total unlocked';
  }

  @override
  String get badgeGroupPlaying => 'Playing';

  @override
  String get badgeGroupSocial => 'Social';

  @override
  String get badgeGroupPerformance => 'Performance';

  @override
  String get badgeGroupReputation => 'Reputation';

  @override
  String get badgeFirstMatchTitle => 'First match';

  @override
  String get badgeFirstMatchDesc => 'Play and record your first match.';

  @override
  String badgeMatchesTitle(int n) {
    return '$n matches played';
  }

  @override
  String badgeMatchesDesc(int n) {
    return 'Play $n matches.';
  }

  @override
  String badgeWeekStreakTitle(int n) {
    return '$n-week streak';
  }

  @override
  String badgeWeekStreakDesc(int n) {
    return 'Play at least one match for $n weeks in a row.';
  }

  @override
  String badgeOpponentsTitle(int n) {
    return '$n different opponents';
  }

  @override
  String badgeOpponentsDesc(int n) {
    return 'Play against $n different players.';
  }

  @override
  String get badgeRivalryTitle => 'Rivalry';

  @override
  String badgeRivalryDesc(int n) {
    return 'Play $n matches against the same player.';
  }

  @override
  String get badgeFirstRatingTitle => 'Fair play';

  @override
  String get badgeFirstRatingDesc => 'Rate an opponent after a match.';

  @override
  String get badgeFirstWinTitle => 'First win';

  @override
  String get badgeFirstWinDesc => 'Win your first match.';

  @override
  String badgeWinStreakTitle(int n) {
    return '$n wins in a row';
  }

  @override
  String badgeWinStreakDesc(int n) {
    return 'Win $n matches in a row.';
  }

  @override
  String get badgeBagelTitle => 'Bagel';

  @override
  String get badgeBagelDesc => 'Win a set 6-0.';

  @override
  String get badgeTiebreakTitle => 'Clutch';

  @override
  String get badgeTiebreakDesc => 'Win a set in a tiebreak.';

  @override
  String get badgeGiantTitle => 'Giant killer';

  @override
  String get badgeGiantDesc =>
      'Beat a player whose ranking score is well above yours.';

  @override
  String get badgeReputationTitle => 'Great sport';

  @override
  String get badgeReputationDesc =>
      'Keep a 4.5+ average rating after at least 5 ratings.';

  @override
  String weekStreakChip(int weeks) {
    return 'Weekly streak: $weeks';
  }

  @override
  String get weekStreakStart => 'Play this week to start a streak';

  @override
  String get weekStreakKeepAlive => 'Play this week to keep your streak';

  @override
  String monthGoalProgress(int done, int goal) {
    return '$done/$goal this month';
  }

  @override
  String bestWeekStreak(int n) {
    return 'Best streak: $n';
  }

  @override
  String get achievementUnlockedTitle => 'Achievement unlocked!';

  @override
  String get achievementNice => 'Nice!';

  @override
  String get achievementViewAll => 'View all achievements';

  @override
  String recapTitle(String month) {
    return 'Your $month in tennis';
  }

  @override
  String recapHomeCardTitle(String month) {
    return 'Your $month recap is ready';
  }

  @override
  String get recapHomeCardSubtitle => 'Tap to see your month in tennis';

  @override
  String recapNudgeTitle(String month) {
    return 'No matches in $month';
  }

  @override
  String recapNudgeBody(String nextMonth) {
    return 'Find a player and start $nextMonth on court.';
  }

  @override
  String get recapNudgeButton => 'Find players';

  @override
  String recapVsPrevious(String diff) {
    return '$diff vs previous month';
  }

  @override
  String get recapSameAsPrevious => 'Same as the previous month';

  @override
  String recapRecord(int wins, int losses, int ties) {
    return '${wins}W - ${losses}L - ${ties}T';
  }

  @override
  String get recapTimeOnCourt => 'Time on court';

  @override
  String recapHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String recapNewOpponents(int n) {
    return '$n new to you';
  }

  @override
  String recapTopOpponent(String name, int n) {
    return 'Most played: $name ($n)';
  }

  @override
  String get recapHighlightTitle => 'Highlight of the month';

  @override
  String get recapHighlightBagel => 'You won a set 6-0!';

  @override
  String get recapHighlightTiebreak => 'You won a set in a tiebreak';

  @override
  String recapHighlightBigWin(String score) {
    return 'Biggest win: $score';
  }

  @override
  String get recapHighlightNone => 'Every match counts. Keep playing!';

  @override
  String get recapCourtTitle => 'Your favorite court';

  @override
  String recapCourtCount(int n) {
    return '$n matches there';
  }

  @override
  String get recapStreakTitle => 'Consistency';

  @override
  String recapBadgesCount(int n) {
    return '$n achievements unlocked';
  }

  @override
  String get recapShare => 'Share';

  @override
  String recapShareText(String link) {
    return 'My month in tennis, tracked with Tennis Match: $link';
  }

  @override
  String get recapSeeLastMonth => 'Last month\'s recap';

  @override
  String get recapShareFailed => 'Couldn\'t share the image';

  @override
  String get linkPlayerSearch => 'Find a registered player';

  @override
  String get linkPlayerHint => 'Search by name';

  @override
  String get linkPlayerNoResults => 'No players found';

  @override
  String get linkPlayerRemove => 'Unlink player';

  @override
  String get linkPlayersHint =>
      'Tip: link registered players so the match also appears in their history.';

  @override
  String get doublesNotMe => 'This wasn\'t me';

  @override
  String get doublesNotMeTitle => 'Remove yourself from this match?';

  @override
  String get doublesNotMeBody =>
      'It will disappear from your history and stats. The other players keep it.';

  @override
  String get doublesNotMeDone => 'You were removed from this match';

  @override
  String get deleteLinkedDoublesWarning =>
      'This match is also in the history of players you linked. Deleting it removes it for everyone.';

  @override
  String get rematchIncomingPending =>
      'This player already sent you a request. Check Match Requests to respond.';

  @override
  String get rematchAlreadyScheduled =>
      'You already have a scheduled match with this player.';

  @override
  String get matchRequestAccepted => 'Match request accepted';

  @override
  String get matchRequestRejected => 'Match request rejected';

  @override
  String get requestRejected => 'Request rejected';

  @override
  String get matchAccepted => 'Match accepted';

  @override
  String get matchCancelled => 'Match cancelled';

  @override
  String get availabilityHint => 'Select the days you are available to play';

  @override
  String get selectCountry => 'Select country';

  @override
  String get noIncomingRequests => 'No incoming match requests';

  @override
  String get noOutgoingRequests => 'No outgoing requests';

  @override
  String get noPlayersAvailable => 'No players available';

  @override
  String get searchPlayerHint => 'Search player by name';

  @override
  String get noSearchResultsTitle => 'No players found';

  @override
  String get noSearchResultsSubtitle => 'Try a different name';

  @override
  String get noMatchesFound => 'No matches found';

  @override
  String get noActiveMatches => 'No active matches';

  @override
  String get noMessagesYet => 'No messages yet 👋';

  @override
  String get noMatchHistory => 'No match history yet';

  @override
  String get playerProfile => 'Player Profile';

  @override
  String get level => 'Level';

  @override
  String get birthDate => 'Birth date';

  @override
  String get yourTennisLevel => 'Your tennis level';

  @override
  String get availability => 'Availability';

  @override
  String get noAvailability => 'No availability set';

  @override
  String get availablePlayers => 'Available Players';

  @override
  String get notLoggedIn => 'Not logged in';

  @override
  String get loginToFindPlayers => 'Please log in to find players';

  @override
  String get failedToLoadProfile => 'Failed to load your profile';

  @override
  String get failedToLoadPlayers => 'Failed to load players';

  @override
  String get failedToLoadUser => 'Failed to load user';

  @override
  String get failedToLoadOutgoing => 'Failed to load outgoing requests';

  @override
  String get incomingRequestsSubtitle =>
      'Match requests you receive will appear here';

  @override
  String get outgoingRequestsSubtitle => 'Requests you send will appear here';

  @override
  String get setYourLevel => 'Set your tennis level';

  @override
  String get setLevelToFindPlayers =>
      'Go back and select your level to find players';

  @override
  String get tryChangingAvailability =>
      'Try changing your availability or check later';

  @override
  String get setAvailabilityToFindPlayers => 'Set availability to find players';

  @override
  String get playMatchesToSeeHistory => 'Play some matches to see them here 🎾';

  @override
  String get requested => 'Requested';

  @override
  String get sentYouRequestBadge => 'Sent you a request';

  @override
  String get tapToRespond => 'Tap to respond';

  @override
  String get invalidUserData => 'Invalid user data';

  @override
  String get availableLabel => 'Available';

  @override
  String get unknown => 'Unknown';

  @override
  String get notSet => 'Not set';

  @override
  String get result => 'Result';

  @override
  String get dateLabel => 'Date';

  @override
  String get headToHead => 'Head-to-Head';

  @override
  String get errorPrefix => 'Error';

  @override
  String get wantsToPlayMatch => 'Wants to play a match';

  @override
  String get notificationsTooltip => 'Notifications';

  @override
  String get noNewNotifications => 'No new notifications';

  @override
  String notificationIncomingRequest(Object name) {
    return '$name wants to play a match';
  }

  @override
  String notificationDoublesLinked(Object name) {
    return '$name added you to a doubles match';
  }

  @override
  String get addProfilePhoto => 'Add a profile photo';

  @override
  String get profilePhotoHint =>
      'Players are more likely to accept requests from people they can see.';

  @override
  String get photoReminderTitle => 'Add your profile photo';

  @override
  String get photoReminderBody =>
      'Players are more likely to accept a request when they can see your face.';

  @override
  String get photoReminderAdd => 'Add photo';

  @override
  String get photoReminderLater => 'Later';

  @override
  String get photoReminderHasPhoto => 'My current photo is fine';

  @override
  String get staleDidYouPlay => 'Did you play this match?';

  @override
  String get staleLogResult => 'Log result';

  @override
  String get staleCancelMatch => 'Cancel match';

  @override
  String staleAutoCancelNotice(Object name) {
    return 'Your match with $name was cancelled due to inactivity';
  }

  @override
  String get profileCardSetAvailability => 'Tap to set your availability';

  @override
  String get profileCardTipTitle => 'Edit your level and availability';

  @override
  String get profileCardTipBody =>
      'Tap your profile card any time to change your level or the days you can play.';

  @override
  String get profileCardTipGotIt => 'Got it';

  @override
  String notificationRequestAccepted(Object name) {
    return '$name accepted your match request';
  }

  @override
  String notificationRequestRejected(Object name) {
    return '$name declined your match request';
  }

  @override
  String get unmatchConfirmation =>
      'Are you sure you want to unmatch? This will remove the chat.';

  @override
  String get unmatchTitle => 'Unmatch?';

  @override
  String get unmatch => 'Unmatch';

  @override
  String get signOut => 'Sign Out';

  @override
  String get myMatchesTitle => 'My Scheduled Matches';

  @override
  String get failedToLoadMatches => 'Failed to load matches';

  @override
  String get refreshOrTryLater => 'Try refreshing or check again later';

  @override
  String get startByFindingPlayer =>
      'Start by finding a player to play with 🎾';

  @override
  String get failedToLoadOpponent => 'Failed to load opponent';

  @override
  String get matchActive => 'Match active';

  @override
  String get matchDetailsTitle => 'Match Details';

  @override
  String get statusLabel => 'Status';

  @override
  String get createdAtLabel => 'Created at';

  @override
  String get openChat => 'Open Chat';

  @override
  String get addMatchResult => 'Add Match Result';

  @override
  String get matchResult => 'Match Result';

  @override
  String get locationLabel => 'Tennis court';

  @override
  String get durationLabel => 'Duration';

  @override
  String get minutesShort => 'min';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get typeMessage => 'Type a message...';

  @override
  String isTyping(Object name) {
    return '$name is typing...';
  }

  @override
  String get addMatchResultTitle => 'Add Match Result';

  @override
  String get useOfficialScoring => 'Use official tennis scoring';

  @override
  String get sets => 'Match Result';

  @override
  String get addSet => '+ Add Set';

  @override
  String get selectMatchDate => 'Select match date';

  @override
  String matchDateLabel(Object date) {
    return 'Match Date: $date';
  }

  @override
  String get durationMinutes => 'Duration (minutes)';

  @override
  String get location => 'Tennis court';

  @override
  String get locationHint => 'e.g. Club Los Cerezos';

  @override
  String get saveResult => 'Save Result';

  @override
  String get profileUpdatedSuccessfully => 'Profile updated successfully';

  @override
  String get setScoresZeroError => 'Set scores cannot both be zero.';

  @override
  String get invalidSetScore => 'Invalid tennis set score.';

  @override
  String get addAtLeastOneSet => 'Add at least one set.';

  @override
  String get mustHaveWinner => 'There must be a winner.';

  @override
  String get enterDuration => 'Enter match duration.';

  @override
  String get enterLocation => 'Enter match location.';

  @override
  String get selectDateError => 'Select match date.';

  @override
  String get matchCompleted => 'Match completed 🎾';

  @override
  String get playerStatisticsTitle => 'Player Statistics';

  @override
  String get noStatsYet => 'No stats yet';

  @override
  String get playFirstMatchStats =>
      'Play your first match to see your statistics 🎾';

  @override
  String get matchesPlayed => 'Matches Played';

  @override
  String get wins => 'Wins';

  @override
  String get losses => 'Losses';

  @override
  String get winRate => 'Win Rate';

  @override
  String get totalSetsWon => 'Total Sets Won';

  @override
  String get totalSetsLost => 'Total Sets Lost';

  @override
  String get totalTiebreaksWon => 'Tiebreaks Won';

  @override
  String get totalTiebreaksLost => 'Tiebreaks Lost';

  @override
  String get averageMatchDuration => 'Average Match Duration';

  @override
  String get failedToLoadStats => 'Failed to load stats';

  @override
  String get failedToOpenFeedbackForm => 'Could not open feedback form';

  @override
  String get failedToSaveResult => 'Failed to save result';

  @override
  String get matchDeleted => 'Match successfully deleted';

  @override
  String get matchNoLongerAvailable => 'The match is no longer available.';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get opponentAcceptedDeletion =>
      'Your opponent accepted the deletion request.';

  @override
  String get opponentRejectedDeletion =>
      'Your opponent rejected the deletion request.';

  @override
  String get youAcceptedDeletion => 'You accepted the deletion request';

  @override
  String get youRejectedDeletion => 'You rejected the deletion request';

  @override
  String get ok => 'OK';

  @override
  String get win => 'WIN';

  @override
  String get loss => 'LOSS';

  @override
  String get deleteMatch => 'Delete Match';

  @override
  String get deleteMatchQuestion => 'Delete match?';

  @override
  String get deleteMatchConfirmation => 'This will request deletion.';

  @override
  String get confirm => 'Confirm';

  @override
  String get waitingOpponentApproval => 'Waiting for opponent approval...';

  @override
  String get opponentRequestedDeletion => 'Opponent requested match deletion';

  @override
  String get deletionAccepted => 'Deletion request accepted';

  @override
  String get deletionRejected => 'Deletion request was rejected';

  @override
  String get deletionAcceptedWaiting =>
      'Deletion request accepted. Waiting for requester confirmation.';

  @override
  String setLabel(Object number) {
    return 'Set $number';
  }

  @override
  String tiebreakEntryLabel(Object number) {
    return 'Tie-break $number';
  }

  @override
  String get tiebreakOnlyScoring => 'Tie-breaks';

  @override
  String get tiebreakOnlyHint =>
      'Each entry is a single tiebreak, not a full set — pick this when you\'re just playing quick tiebreaks instead of a full match.';

  @override
  String get shortSetScoring => 'Short set';

  @override
  String get shortSetHint =>
      'Best of 2 sets to 4 games, win by 2 — a tiebreak decides a set at 3-3 (recorded as 4-3). If the sets are split 1-1, a super tie-break to 10 (win by 2) decides the match.';

  @override
  String get superTiebreakLabel => 'Super Tie-break';

  @override
  String get officialSuperTiebreakOption => 'Decide with a super tie-break';

  @override
  String get officialSuperTiebreakOptionHint =>
      'If the sets split 1-1, play a super tie-break to 10 (win by 2) instead of a 3rd set.';

  @override
  String matchResultSentence(Object winnerName, Object loserName) {
    return '$winnerName defeated $loserName';
  }

  @override
  String matchResultSentenceDoubles(Object winnerName, Object loserName) {
    return '$winnerName defeated $loserName';
  }

  @override
  String get completeProfile => 'Complete Profile';

  @override
  String get selectBirthdate => 'Select birthdate';

  @override
  String get city => 'City';

  @override
  String get cityOfResidence => 'City of residence';

  @override
  String get countryOfResidence => 'Country of residence';

  @override
  String get cityHint => 'Start typing and pick your city';

  @override
  String cityUseAnyway(String city) {
    return 'Use \"$city\" anyway';
  }

  @override
  String get country => 'Country';

  @override
  String get requiredField => 'This field is required';

  @override
  String get selectAvailability => 'Select your availability';

  @override
  String get save => 'Save';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get logMatchCard => 'Log Singles Match';

  @override
  String get logMatch => 'Log a Match';

  @override
  String get logMatchSubtitle => 'Record a match against any opponent';

  @override
  String get guestOpponentName => 'Opponent\'s name';

  @override
  String get guestOpponentPhone => 'Opponent\'s WhatsApp number (optional)';

  @override
  String get guestMatchSaved => 'Match saved successfully 🎾';

  @override
  String get failedToSaveGuestMatch => 'Failed to save match';

  @override
  String get shareViaWhatsApp => 'Share via WhatsApp';

  @override
  String get skipSharing => 'Skip';

  @override
  String get shareMatchTitle => 'Share result with opponent?';

  @override
  String get shareMatchSubtitle =>
      'Send this result via WhatsApp and invite your opponent to join Tennis Match';

  @override
  String get whatsappNotInstalled => 'WhatsApp is not installed on this device';

  @override
  String get phoneNumberHint => 'e.g. +1 234 567 8900';

  @override
  String get phoneNumberLabel => 'Phone number (for match claims)';

  @override
  String get phoneNumberSaved => 'Phone number saved';

  @override
  String get guestOpponent => 'Guest';

  @override
  String get claimedMatchesMerged =>
      'Your past match results have been linked to your account 🎾';

  @override
  String get yourPhoneNumber => 'Your phone number';

  @override
  String get phoneOptionalHint => 'Used to link matches logged by opponents';

  @override
  String get invalidPhoneNumber =>
      'Please enter a valid phone number with country code';

  @override
  String get guestMatchBadge => 'GUEST';

  @override
  String get vsLabel => 'vs';

  @override
  String get opponentLabel => 'Opponent';

  @override
  String whatsappMessageTemplate(
    Object opponentName,
    Object playerName,
    Object score,
    Object location,
    Object date,
    Object appLink,
  ) {
    return 'Hi $opponentName! 🎾 We just played a tennis match and I recorded the result on Tennis Match:\n\n$playerName vs $opponentName\nScore: $score\nLocation: $location\nDate: $date\n\nDownload Tennis Match to save your stats and track your matches too!\n$appLink\n\nSee you on the court! 🎾';
  }

  @override
  String get nameLabel => 'Your name';

  @override
  String get deleteGuestMatchConfirmation =>
      'Are you sure you want to delete this match? This action cannot be undone.';

  @override
  String get tiebreakLabel => 'Tiebreak score';

  @override
  String get tiebreakPointsLabel => 'Points';

  @override
  String get enterTiebreakScore => 'Please enter the tiebreak score.';

  @override
  String get invalidTiebreakScore =>
      'Invalid tiebreak score. Winner must reach at least 7, win by 2.';

  @override
  String get invalidShortSetScore =>
      'Invalid short set score. Winner must reach 4 games, win by 2 (or 4-3 with a tiebreak).';

  @override
  String get invalidSuperTiebreakScore =>
      'Invalid super tie-break score. Winner must reach at least 10 points, win by 2.';

  @override
  String get tiebreakWinnerMismatch => 'Tiebreak winner must match set winner.';

  @override
  String get logDoubles => 'Log Doubles Match';

  @override
  String get logDoublesMatch => 'Log a Doubles Match';

  @override
  String get team1 => 'Your Team';

  @override
  String get team2 => 'Opponent Team';

  @override
  String get yourPartner => 'Your partner\'s name';

  @override
  String get opponent1 => 'Opponent 1 name';

  @override
  String get opponent2 => 'Opponent 2 name';

  @override
  String get singles => 'Singles';

  @override
  String get doubles => 'Doubles';

  @override
  String get doublesMatchSaved => 'Doubles match saved 🎾';

  @override
  String get failedToSaveDoublesMatch => 'Failed to save doubles match';

  @override
  String get team1Won => 'Your team won';

  @override
  String get team2Won => 'Opponent team won';

  @override
  String get winnerTeam => 'Winner';

  @override
  String get doublesResult => 'Doubles Result';

  @override
  String get noDoublesHistory => 'No doubles matches yet';

  @override
  String get playDoublesToSeeHistory => 'Log a doubles match to see it here 🎾';

  @override
  String get noDoublesStats => 'No doubles stats yet';

  @override
  String get playFirstDoublesMatch =>
      'Log your first doubles match to see your statistics 🎾';

  @override
  String get doublesMatchesPlayed => 'Doubles Played';

  @override
  String get doublesWins => 'Doubles Wins';

  @override
  String get doublesLosses => 'Doubles Losses';

  @override
  String get doublesWinRate => 'Doubles Win Rate';

  @override
  String get doublesSetsWon => 'Sets Won';

  @override
  String get doublesSetsLost => 'Sets Lost';

  @override
  String get doublesTiebreaksWon => 'Tiebreaks Won';

  @override
  String get doublesTiebreaksLost => 'Tiebreaks Lost';

  @override
  String get doublesAvgDuration => 'Average Duration';

  @override
  String get statsResultsTitle => 'Results';

  @override
  String get statsSetsTitle => 'Sets';

  @override
  String get statsTiebreaksTitle => 'Tiebreaks';

  @override
  String get statsActivityTitle => 'Matches per month';

  @override
  String get statsMatchesPerMonthSubtitle => 'Last 6 months';

  @override
  String get currentStreakTitle => 'Current Streak';

  @override
  String winStreakLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-match win streak',
      one: '1-match win streak',
    );
    return '$_temp0';
  }

  @override
  String lossStreakLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-match losing streak',
      one: '1-match losing streak',
    );
    return '$_temp0';
  }

  @override
  String get noActiveStreak => 'No active streak';

  @override
  String get featureRecord => 'Record singles and doubles matches';

  @override
  String get allowTie => 'Allow tie result';

  @override
  String get tieMatchLabel => 'TIE';

  @override
  String get matchEndedAsTie => 'This match ended as a tie';

  @override
  String get tieTooltip =>
      'Check this if the match ended without a winner (e.g. time ran out or both players won equal sets)';

  @override
  String get ties => 'Ties';

  @override
  String get scheduleMatch => 'Schedule Match';

  @override
  String get scheduleMatchDate => 'Schedule a date for this match';

  @override
  String get scheduledFor => 'Scheduled for';

  @override
  String get changeSchedule => 'Change';

  @override
  String get cancelSchedule => 'Remove';

  @override
  String get matchScheduledConfirm => 'Match scheduled!';

  @override
  String get matchReminderTitle => '🎾 Match Reminder';

  @override
  String matchReminder24hBody(String opponent) {
    return 'Your match with $opponent is tomorrow!';
  }

  @override
  String matchReminder1hBody(String opponent) {
    return 'Your match with $opponent starts in 1 hour!';
  }

  @override
  String get scheduleMaxDaysError => 'You can only schedule up to 7 days ahead';

  @override
  String get schedulePastError => 'Please select a future date and time';

  @override
  String get themeSelector => 'Theme';

  @override
  String get matchNotesLabel => 'Match Notes';

  @override
  String get matchNotesHint =>
      'Add any additional comments about this match (optional)';

  @override
  String get matchNotesSection => 'Notes';

  @override
  String get requestExpired => 'Request expired';

  @override
  String get requestExpiredTitle => '🎾 Match Request Expired';

  @override
  String requestExpiredBody(String opponent) {
    return 'Your match request to $opponent has expired after 2 days';
  }

  @override
  String get themeDefault => 'Default';

  @override
  String get themeHardCourt1 => 'Hard court 1';

  @override
  String get themeClay => 'Clay';

  @override
  String get themeGrass => 'Grass';

  @override
  String get themeHardCourt2 => 'Hard court 2';

  @override
  String get filterTitle => 'Filter matches';

  @override
  String get filterClear => 'Clear all';

  @override
  String get filterApply => 'Apply filters';

  @override
  String get filterByName => 'By opponent name';

  @override
  String get filterNameHint => 'Search opponent...';

  @override
  String get filterByResult => 'By result';

  @override
  String get filterByType => 'By match type';

  @override
  String get filterGuest => 'Guest';

  @override
  String get filterByDate => 'By date';

  @override
  String get filterThisMonth => 'This month';

  @override
  String get filterLast3Months => 'Last 3 months';

  @override
  String get filterRegistered => 'Registered';

  @override
  String get uploadingPhoto => 'Uploading photo...';

  @override
  String get photoUpdated => 'Profile photo updated!';

  @override
  String get photoUploadError => 'Failed to upload photo. Please try again.';

  @override
  String get tapToChangePhoto => 'Tap to change photo';

  @override
  String get filterMyCity => 'My city';

  @override
  String get filterAllCities => 'All cities';

  @override
  String cityFilterHint(String city) {
    return 'Showing players in $city';
  }

  @override
  String get noCitySet => 'Set your city in your profile to filter by location';

  @override
  String get termsAcceptText => 'I have read and accept the ';

  @override
  String get privacyPolicyLink => 'Privacy Policy';

  @override
  String get scoringModeLabel => 'Scoring format';

  @override
  String get officialScoring => 'Official';

  @override
  String get proSetScoring => 'Pro-set (8 games)';

  @override
  String get openScoring => 'Open';

  @override
  String get proSetHint =>
      'Single set to 8 games, tiebreak at 7-7. Match ends after this one set.';

  @override
  String get invalidProSetScore =>
      'Invalid pro-set score. Must reach 8 games (win by 2) or use a 7-7 tiebreak.';

  @override
  String matchesPlayedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches played',
      one: '1 match played',
      zero: 'No matches played yet',
    );
    return '$_temp0';
  }

  @override
  String get completeRequiredFields => 'Please complete all required fields';

  @override
  String get matchScheduledWithReminders =>
      'Match scheduled! 🎾 Reminders will be sent 24h and 1h before the match.';

  @override
  String get remindersWillBeSent =>
      '🔔 Reminders will be sent 24h and 1h before the match';

  @override
  String get safetyTipMessage =>
      '🎾 Safety tip: If this is your first time meeting this player, arrange to meet at the tennis court — a public, well-known location.';

  @override
  String get rateOpponentButton => 'Rate opponent';

  @override
  String get rateOpponentDialogTitle => 'Rate this match';

  @override
  String get opponentNoShowLabel => 'This player didn\'t show up';

  @override
  String ratingSubmittedStars(Object stars) {
    return 'You rated this match $stars/5 ⭐';
  }

  @override
  String get ratingSubmittedNoShow => 'You reported a no-show for this match';

  @override
  String ratingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ratings',
      one: '1 rating',
    );
    return '$_temp0';
  }

  @override
  String noShowsReported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count no-shows reported',
      one: '1 no-show reported',
    );
    return '$_temp0';
  }

  @override
  String get eloRatingLabel => 'Ranking score';

  @override
  String get ratingLabel => 'Rating';

  @override
  String get noShowsLabel => 'No-shows';

  @override
  String get notRatedYetBadge => 'Not rated yet';

  @override
  String get you => 'You';

  @override
  String get rankingTitle => 'Ranking';

  @override
  String rankingCityHeader(String city) {
    return 'Ranking in $city';
  }

  @override
  String get rankingNoCityTitle => 'No city set';

  @override
  String get rankingNoCitySubtitle =>
      'Set your city in your profile to see your local ranking.';

  @override
  String rankingMatchesNeeded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Play $count more Official or Pro-Set matches against players registered in the app to appear on this ranking',
      one:
          'Play 1 more Official or Pro-Set match against a player registered in the app to appear on this ranking',
    );
    return '$_temp0';
  }

  @override
  String get rankingEmptyTitle => 'No ranking yet';

  @override
  String get rankingEmptySubtitle =>
      'No one in this city has played enough rated matches yet. Be the first!';

  @override
  String rankingPositionLabel(int position, String city) {
    return '#$position in $city';
  }

  @override
  String get doublesShareMatchTitle => 'Share result with the group?';

  @override
  String get doublesShareMatchSubtitle =>
      'Send this result via WhatsApp and invite your doubles partners to join Tennis Match';

  @override
  String doublesWhatsappMessageTemplate(
    Object team1Player1,
    Object team1Player2,
    Object team2Player1,
    Object team2Player2,
    Object score,
    Object location,
    Object date,
    Object appLink,
  ) {
    return 'Hi! 🎾 We just played a doubles tennis match and recorded the result on Tennis Match:\n\n$team1Player1 & $team1Player2\nvs\n$team2Player1 & $team2Player2\n\nScore: $score\nLocation: $location\nDate: $date\n\nDownload Tennis Match to save your stats and track your matches too!\n$appLink\n\nSee you on the court! 🎾';
  }

  @override
  String get dangerZoneTitle => 'Danger Zone';

  @override
  String get deleteAccountButton => 'Delete my account';

  @override
  String get deleteAccountDialogTitle => 'Delete your account?';

  @override
  String get deleteAccountWarning =>
      'This permanently deletes your profile, stats, and sign you out — this cannot be undone. Matches you\'ve already played will remain visible in other players\' history, since that information belongs to them too, but you won\'t be able to recover your own account or data. If you use Tennis Match again later, you\'ll start from zero.';

  @override
  String get deleteAccountConfirmWord => 'DELETE';

  @override
  String deleteAccountConfirmHint(String word) {
    return 'Type $word to confirm';
  }

  @override
  String get deleteAccountInProgress => 'Deleting your account…';

  @override
  String get deleteAccountSuccess => 'Your account has been deleted.';

  @override
  String get deleteAccountError =>
      'Something went wrong deleting your account. Please try again.';

  @override
  String get recentActivityTitle => 'Recent Activity';

  @override
  String get recentActivityCardSubtitle =>
      'See what your city has been playing this week';

  @override
  String get recentActivityCardSeeAll => 'See all';

  @override
  String recentActivityCityHeader(String city) {
    return 'This week in $city';
  }

  @override
  String get recentActivityNoCityTitle => 'No city set';

  @override
  String get recentActivityNoCitySubtitle =>
      'Set your city in your profile to see local match activity.';

  @override
  String get recentActivityEmptyTitle => 'No matches yet this week';

  @override
  String get recentActivityEmptySubtitle =>
      'Once players in your city log a match, it\'ll show up here.';

  @override
  String recentActivityWinnerLine(String winner, String loser) {
    return '$winner defeated $loser';
  }

  @override
  String recentActivityWinnerLineDoubles(String winner, String loser) {
    return '$winner defeated $loser';
  }

  @override
  String recentActivityTieLine(String player1, String player2) {
    return '$player1 and $player2 tied';
  }

  @override
  String daysAgoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String playersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count players',
      one: '1 player',
    );
    return '$_temp0';
  }

  @override
  String notificationDeletionRequest(String name) {
    return '$name asked to delete a match';
  }

  @override
  String get statsByFormatTitle => 'Matches by scoring format';

  @override
  String get notYouSwitchAccount => 'Not you? Use a different account';

  @override
  String get switchAccountTitle => 'Switch account?';

  @override
  String get switchAccountBody =>
      'You\'ll be signed out and taken back to the login screen so you can choose another account.';

  @override
  String switchAccountSignedInAs(String email) {
    return 'Signed in as $email';
  }

  @override
  String get levelCo6 => '6th category';

  @override
  String get levelCo5 => '5th category';

  @override
  String get levelCo4 => '4th category';

  @override
  String get levelCo3 => '3rd category';

  @override
  String get levelCo2 => '2nd category';

  @override
  String get levelCo6Desc => 'Beginner. Just learning to rally and serve.';

  @override
  String get levelCo5Desc =>
      'You know the rules, keep a basic game going and are playing your first tournaments.';

  @override
  String get levelCo4Desc =>
      'Intermediate. You keep consistent rallies, serve regularly and are starting to compete.';

  @override
  String get levelCo3Desc =>
      'Upper-intermediate. You handle all the strokes, have good tactics and play tournaments often.';

  @override
  String get levelCo2Desc =>
      'Advanced club player. The highest amateur category.';

  @override
  String get levelNtrpLow => '1.5 or below';

  @override
  String get levelNtrpHigh => '5.5 or above';

  @override
  String get levelNtrpDesc15 =>
      'Just starting. You are working on getting the ball in play.';

  @override
  String get levelNtrpDesc20 =>
      'You have some on-court experience but still lack consistency and match play.';

  @override
  String get levelNtrpDesc25 => 'You can sustain a short rally at a slow pace.';

  @override
  String get levelNtrpDesc30 =>
      'Fairly consistent at medium pace, with little control of direction, depth and power.';

  @override
  String get levelNtrpDesc35 =>
      'More dependable strokes and some direction control, but still make unforced errors.';

  @override
  String get levelNtrpDesc40 =>
      'Dependable strokes, you place the ball and start using spin and variety.';

  @override
  String get levelNtrpDesc45 =>
      'You are starting to control pace and spin and stay consistent under pressure.';

  @override
  String get levelNtrpDesc50 =>
      'Strong, reliable shots and good tactics. Experienced tournament player.';

  @override
  String get levelNtrpDesc55 => 'Competitive, tournament-level player.';

  @override
  String get levelPickerHint => 'Not sure? Choose the lower one.';

  @override
  String get levelSuggestedTag => 'Suggested';

  @override
  String get levelPromptTitle => 'Choose your skill level';

  @override
  String get levelPromptBody =>
      'We\'ve improved skill levels so you can find players closer to your game. Pick the one that fits you best.';

  @override
  String get levelPromptChoose => 'Choose level';

  @override
  String get levelFilterTitle => 'Skill level';

  @override
  String get levelFilterAll => 'All levels';

  @override
  String get levelFilterFrom => 'From';

  @override
  String get levelFilterTo => 'To';

  @override
  String get levelFilterClear => 'Clear filter';

  @override
  String get levelFilterHiddenNote =>
      'Players without a level are hidden while this filter is on.';

  @override
  String get levelFilterApply => 'Apply';

  @override
  String linkedMatchNote(Object name) {
    return '$name has 2 days to confirm this match; otherwise it confirms automatically.';
  }

  @override
  String linkedOpponentSuggestion(Object name) {
    return '$name is in the app. Link them?';
  }

  @override
  String get linkSuggestionYes => 'Link';

  @override
  String get linkSuggestionNo => 'Not now';

  @override
  String get sendForConfirmation => 'Send for confirmation';

  @override
  String linkedMatchSent(Object name) {
    return 'Sent! $name will be asked to confirm the match.';
  }

  @override
  String get linkedLimitDaily =>
      'You have too many matches waiting for confirmation or rejected (up to 5). Wait for answers and try again.';

  @override
  String linkedLimitOpponent(Object name) {
    return 'You already sent $name a match in the last 24 hours. Wait for their answer or try again tomorrow.';
  }

  @override
  String get linkedConfirmTitle => 'Confirm match';

  @override
  String linkedConfirmQuestion(Object name) {
    return '$name logged this match with you. Is it correct?';
  }

  @override
  String get linkedConfirmButton => 'Confirm';

  @override
  String get linkedRejectButton => 'Reject';

  @override
  String get linkedRejectDialogTitle => 'Reject this match?';

  @override
  String get linkedRejectDialogBody =>
      'The other player will be notified and the match won\'t count.';

  @override
  String get linkedConfirmedSnack => 'Match confirmed';

  @override
  String get linkedRejectedSnack => 'Match rejected';

  @override
  String get linkedNoLongerPending =>
      'This match was already answered or withdrawn.';

  @override
  String linkedAutoConfirmOn(Object date) {
    return 'Confirms automatically on $date';
  }

  @override
  String notificationLinkedConfirm(Object name) {
    return '$name logged a match with you — confirm it';
  }

  @override
  String notificationLinkedRejected(Object name) {
    return '$name rejected the match you logged';
  }

  @override
  String get awaitingConfirmationTitle => 'Awaiting confirmation';

  @override
  String get linkedWithdrawButton => 'Withdraw';

  @override
  String get linkedWithdrawDialogTitle => 'Withdraw this match?';

  @override
  String get linkedWithdrawDialogBody =>
      'It will be cancelled and won\'t count.';

  @override
  String linkedLimitPair(Object name) {
    return 'You can log up to 3 confirmed matches per day with $name. This keeps the ranking fair. Try again tomorrow.';
  }

  @override
  String get appTourMenu => 'App tour';

  @override
  String get tourSkip => 'Skip';

  @override
  String get tourBack => 'Back';

  @override
  String get tourNext => 'Next';

  @override
  String get tourWelcomeTitle => 'Welcome to Tennis Match!';

  @override
  String get tourWelcomeBody =>
      'A quick tour (about a minute) to show you around. You can skip it at any time.';

  @override
  String get tourProfileTitle => 'Your profile';

  @override
  String get tourProfileBody =>
      'Set your level and availability here so other players can find you. Tap the card to edit them.';

  @override
  String get tourLogTitle => 'Log Match';

  @override
  String get tourLogBody =>
      'Record your singles or doubles results here, even against players who aren\'t in the app yet.';

  @override
  String get tourFindTitle => 'Find Players';

  @override
  String get tourFindBody =>
      'Search for players in your city, filter by level and send a match request.';

  @override
  String get tourRequestsTitle => 'Match Requests';

  @override
  String get tourRequestsBody =>
      'Accept or reject requests here. The bell at the top lets you know when something new happens.';

  @override
  String get tourScheduledTitle => 'My Scheduled Matches';

  @override
  String get tourScheduledBody =>
      'Matches you\'ve agreed on live here. Chat with your opponent and log the result after you play.';

  @override
  String get tourActivityTitle => 'My Activity';

  @override
  String get tourActivityBody => 'Your match history, stats and achievements.';

  @override
  String get tourRankingTitle => 'Ranking';

  @override
  String get tourRankingBody =>
      'The leaderboard for your city. You\'ll appear after playing 5 ranked matches against players registered in the app.';

  @override
  String get tourMenuTitle => 'Menu';

  @override
  String get tourMenuBody =>
      'Your profile, feedback, About and Sign out are here. You can replay this tour from this menu at any time.';

  @override
  String get tourFinalTitle => 'You\'re all set!';

  @override
  String get tourFinalBody =>
      'Find a player near you and play your first match.';

  @override
  String get tourFinalButton => 'Go find your first Tennis Match';

  @override
  String get updateRequiredTitle => 'Update required';

  @override
  String get updateRequiredBody =>
      'A new version of Tennis Match is available. Please update to keep using the app.';

  @override
  String get updateNow => 'Update now';
}
