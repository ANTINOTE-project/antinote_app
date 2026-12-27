// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get theme => 'Theme';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeCoral => 'Coral';

  @override
  String get themeGreen => 'Green';

  @override
  String get themeTeal => 'Teal';

  @override
  String get themePurple => 'Purple';

  @override
  String get themeBlue => 'Blue';

  @override
  String get themeAmber => 'Amber';

  @override
  String get today => 'Today';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get anErrorOccurred => 'An error occurred';

  @override
  String get errorNoConnection => 'No connection';

  @override
  String get errorNoConnectionSubtitle =>
      'Check your internet connection and try again';

  @override
  String get errorCredentials => 'Invalid credentials';

  @override
  String get errorCredentialsSubtitle =>
      'Log in to your account again from the settings';

  @override
  String get errorPronote => 'Pronote refused the request';

  @override
  String get cancel => 'Cancel';

  @override
  String get validate => 'Confirm';

  @override
  String get retry => 'Try again';

  @override
  String get home => 'Home';

  @override
  String get timetable => 'Timetable';

  @override
  String get grades => 'Grades';

  @override
  String get homeworks => 'Homework';

  @override
  String get communication => 'Inbox';

  @override
  String get homeShowMore => 'Show more';

  @override
  String get homeAttendance => 'School Life';

  @override
  String get homeExams => 'Exams';

  @override
  String homeHiName(Object name) {
    return 'Hi $name!';
  }

  @override
  String get absenceNotJustified => 'Unjustified absence';

  @override
  String absenceDuration(DateTime date, DateTime startTime, DateTime endTime) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMMEEEEd(
      localeName,
    );
    final String dateString = dateDateFormat.format(date);
    final intl.DateFormat startTimeDateFormat = intl.DateFormat(
      'HH\'h\'mm',
      localeName,
    );
    final String startTimeString = startTimeDateFormat.format(startTime);
    final intl.DateFormat endTimeDateFormat = intl.DateFormat(
      'HH\'h\'mm',
      localeName,
    );
    final String endTimeString = endTimeDateFormat.format(endTime);

    return '$dateString from $startTimeString to $endTimeString';
  }

  @override
  String get fieldNotFilled => 'Not specified';

  @override
  String classTiming(DateTime startTime, DateTime endTime) {
    final intl.DateFormat startTimeDateFormat = intl.DateFormat(
      'HH\'h\'mm',
      localeName,
    );
    final String startTimeString = startTimeDateFormat.format(startTime);
    final intl.DateFormat endTimeDateFormat = intl.DateFormat(
      'HH\'h\'mm',
      localeName,
    );
    final String endTimeString = endTimeDateFormat.format(endTime);

    return '$startTimeString - $endTimeString';
  }

  @override
  String classTimingDuration(
    DateTime startTime,
    DateTime endTime,
    String duration,
  ) {
    final intl.DateFormat startTimeDateFormat = intl.DateFormat(
      'HH\'h\'mm',
      localeName,
    );
    final String startTimeString = startTimeDateFormat.format(startTime);
    final intl.DateFormat endTimeDateFormat = intl.DateFormat(
      'HH\'h\'mm',
      localeName,
    );
    final String endTimeString = endTimeDateFormat.format(endTime);

    return '$startTimeString - $endTimeString ($duration)';
  }

  @override
  String get latestGrades => 'Latest grades';

  @override
  String get services => 'Services';

  @override
  String gradeOf(Object service) {
    return '$service grade';
  }

  @override
  String get averageSelf => 'General avg.';

  @override
  String get selfServiceAverage => 'Service avg.';

  @override
  String get averageClass => 'Class avg.';

  @override
  String get coefficient => 'Coefficient';

  @override
  String get detailsAllExams => 'All evaluations';

  @override
  String get gradeCount => 'Grade count';

  @override
  String get youGot => 'You got';

  @override
  String get bestGrade => 'Best grade';

  @override
  String get worstGrade => 'Worst grade';

  @override
  String get gradeAbsent => 'Abs';

  @override
  String get gradeAbsentZero => 'Abs (0)';

  @override
  String get gradeNotHanded => 'NH';

  @override
  String get gradeNotHandedZero => 'NH (0)';

  @override
  String get gradeExemption => 'Exmpt';

  @override
  String get gradeNotGraded => 'Not graded';

  @override
  String get gradeInapt => 'Inapt';

  @override
  String get gradeCongratulations => 'Congratulations';

  @override
  String gradeCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grades',
      one: '$count grade',
      zero: 'No grades',
    );
    return '$_temp0';
  }

  @override
  String get gradesReport => 'Report';

  @override
  String get classGradesReport => 'Class report';

  @override
  String get reportUnpublished => 'Report not yet published';

  @override
  String get reportComment => 'Comments';

  @override
  String get reportOtherSubjects => 'Other subjects';

  @override
  String reportCoefficient(Object value) {
    return 'Coef. $value';
  }

  @override
  String get gradeMin => 'Min.';

  @override
  String get gradeMax => 'Max.';

  @override
  String get noCourseToday => 'You don\'t have any class,\nenjoy!';

  @override
  String get lunch => 'Bon appetit!';

  @override
  String gap(Object duration) {
    return '$duration of free time';
  }

  @override
  String get detention => 'Detention';

  @override
  String get pedagogicalActivity => 'Pedagogical activity';

  @override
  String get noSubject => 'Unknown subject';

  @override
  String get contentTeachers => 'Teachers';

  @override
  String get contentPersonal => 'Personal';

  @override
  String get contentClassrooms => 'Classrooms';

  @override
  String get contentVirtualClassrooms => 'Virtual classrooms';

  @override
  String get contentClassGroups => 'Groups';

  @override
  String get contentClasses => 'Classes';

  @override
  String get contentUnknowns => 'Unknowns';

  @override
  String recipient(Object recipient) {
    return 'To $recipient';
  }

  @override
  String get self => 'me';

  @override
  String get nominativePoll => 'nominative poll';

  @override
  String get anonymousPoll => 'anonymous poll';

  @override
  String get raMessage => 'I have taken note of this information';

  @override
  String get couldNotLoad => 'The instance could not be loaded...';

  @override
  String get instanceName => 'Instance name';

  @override
  String instanceNameValue(Object loginName, Object mainName) {
    return '$mainName ($loginName when disconnected)';
  }

  @override
  String get remoteVersion => 'Instance version';

  @override
  String get remoteYear => 'Year';

  @override
  String remoteYearSubtitle(DateTime start, DateTime end) {
    final intl.DateFormat startDateFormat = intl.DateFormat(
      'dd/MM/yy',
      localeName,
    );
    final String startString = startDateFormat.format(start);
    final intl.DateFormat endDateFormat = intl.DateFormat(
      'dd/MM/yy',
      localeName,
    );
    final String endString = endDateFormat.format(end);

    return '$startString ➔ $endString';
  }

  @override
  String get remotePeriods => 'Periods';

  @override
  String get virtualClassroom => 'Conf. call';

  @override
  String get homeworkDoneStudent => 'I finished';

  @override
  String get homeworkNotDoneStudent => 'I did not finish';

  @override
  String get homeworkDoneParent => 'Done';

  @override
  String get homeworkNotDoneParent => 'Not done';

  @override
  String weekRange(DateTime weekStart, DateTime weekEnd) {
    final intl.DateFormat weekStartDateFormat = intl.DateFormat.MMMd(
      localeName,
    );
    final String weekStartString = weekStartDateFormat.format(weekStart);
    final intl.DateFormat weekEndDateFormat = intl.DateFormat.MMMd(localeName);
    final String weekEndString = weekEndDateFormat.format(weekEnd);

    return '$weekStartString – $weekEndString';
  }

  @override
  String get homeworkDescription => 'Description';

  @override
  String get homeworkAttachments => 'Attachments';

  @override
  String givenTheForThe(DateTime given, DateTime deadline) {
    final intl.DateFormat givenDateFormat = intl.DateFormat(
      'dd/MM',
      localeName,
    );
    final String givenString = givenDateFormat.format(given);
    final intl.DateFormat deadlineDateFormat = intl.DateFormat(
      'dd/MM',
      localeName,
    );
    final String deadlineString = deadlineDateFormat.format(deadline);

    return 'Given on $givenString for $deadlineString';
  }

  @override
  String get homeworkDifficulty => 'Difficulty';

  @override
  String get homeworkRenderPronote => 'To be submitted online';

  @override
  String get homeworkRenderNone => 'Nothing to submit';

  @override
  String get homeworkRenderPaper => 'To be submitted by hand';

  @override
  String get homeworkRenderKiosque => 'To be submitted at the kiosk';

  @override
  String get homeworkRenderPronoteAudio =>
      'Audio recording to be submitted online';

  @override
  String get noHomeworkForWeek => 'No homework for this week!';

  @override
  String get homeworkRenderLabel => 'Submission';

  @override
  String homeworkAttachmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attachments',
      one: '1 attachment',
    );
    return '$_temp0';
  }

  @override
  String get homeworkUpdateFailed => 'Homework update failed';

  @override
  String get appSettings => 'App settings';

  @override
  String get goToAppSettings => 'Go to app settings';

  @override
  String get deviceTheme => 'Use the device theme';

  @override
  String get deviceThemeDescription =>
      'The theme will change according to your wallpaper';

  @override
  String get network => 'Network';

  @override
  String get reconnectAccount => 'Reconnect the account';

  @override
  String get sendNavigationRequests => 'Send navigation requests';

  @override
  String get sendNavigationRequestsSubtitle =>
      'When disabled, speed gains may be observed (this differs from the official app\'s behavior)';

  @override
  String get noMenuForToday => 'No menu for today!';

  @override
  String get menu => 'Menu';

  @override
  String lunchFor(DateTime day) {
    final intl.DateFormat dayDateFormat = intl.DateFormat('dd/MM', localeName);
    final String dayString = dayDateFormat.format(day);

    return 'Lunch for $dayString';
  }

  @override
  String dinnerFor(DateTime day) {
    final intl.DateFormat dayDateFormat = intl.DateFormat('dd/MM', localeName);
    final String dayString = dayDateFormat.format(day);

    return 'Dinner for $dayString';
  }

  @override
  String get defaultConfig => 'Default configuration';

  @override
  String get breakConfig => 'Break';

  @override
  String get transferConfig => 'Transfer';

  @override
  String get afterClassConfig => 'After class';

  @override
  String get beforeClassConfig => 'Before class';

  @override
  String get lunchConfig => 'Lunch';

  @override
  String get pauseConfig => 'Study time';

  @override
  String get classConfig => 'Class';

  @override
  String get no => 'No';

  @override
  String get yes => 'Yes';

  @override
  String get veryFavorable => 'Highly favorable';

  @override
  String get veryFavorableAbbr => 'H. fav.';

  @override
  String get favorable => 'Favorable';

  @override
  String get favorableAbbr => 'Fav.';

  @override
  String get reserved => 'Reservations';

  @override
  String get reservedAbbr => 'Rsvn.';

  @override
  String get unfavorable => 'Unfavorable';

  @override
  String get unfavorableAbbr => 'Unfav.';

  @override
  String get none => 'None';

  @override
  String get boardOpinion => 'Board opinion';

  @override
  String shortDate(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat(
      'EEEE dd MMMM',
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String shortWeekday(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.EEEE(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String monthDay(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String get communicationUnavailable =>
      'The communication page will be available in an upcoming update, stay tuned!';

  @override
  String get communicationSearchHint => 'Search threads';

  @override
  String get communicationDiscussions => 'Discussions';

  @override
  String get communicationNews => 'News';

  @override
  String get communicationPolls => 'Polls';

  @override
  String get communicationUnreadOnly => 'Unread';

  @override
  String get communicationNoResults => 'No results';

  @override
  String get discussionReplyHint => 'Write a reply';

  @override
  String get application => 'Application';

  @override
  String get about => 'About';

  @override
  String get appName => 'ANTINOTE';

  @override
  String get appLegalese =>
      'The ANTINOTE app is free and open-source, available under the MIT license. We offer new functionnality using a connection to your PRONOTE account. We are not affiliated with Index-Education, and we do not offer guaranties in any way, shape, of form regarding the use of this software. Made with ❤ by the ANTINOTE team';

  @override
  String get openAccountSettings => 'Open account settings';

  @override
  String get homeworksNotificationDescription =>
      'Notification when a new homework is published';

  @override
  String newHomework(String subject, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$subject → $dateString';
  }

  @override
  String get accountSyncSettings => 'Background sync';

  @override
  String get accountSyncSettingsSubtitle =>
      'Choose what you want to sync in the background';

  @override
  String get accountNotFound => 'Account not found…';

  @override
  String get calendarSync => 'Calendar';

  @override
  String get calendarSyncSubtitle =>
      'Syncs your timetable with your phone\'s calendar and updates it in the backgorund';

  @override
  String get timetableSync => 'Changes in timetable';

  @override
  String get timetableSyncSubtitle =>
      'Notifies you when edits are performed on your timetable';

  @override
  String get newsSync => 'News';

  @override
  String get newsSyncSubtitle => 'When you receive an announcement or a poll';

  @override
  String get discussionSync => 'Direct Messages';

  @override
  String get discussionSyncSubtitle => 'When a DM is received';

  @override
  String get homeworkSync => 'Homeworks';

  @override
  String get homeworkSyncSubtitle => 'When new homework is published';

  @override
  String get gradeSync => 'Grades';

  @override
  String get gradeSyncSubtitle => 'When a new grade is published';

  @override
  String get menuSync => 'Menus';

  @override
  String get menuSyncSubtitle =>
      'Sent before lunch to tell you what the menu is';

  @override
  String get sync => 'Sync';

  @override
  String get syncing => 'Syncing…';

  @override
  String get syncSuccessful => 'Sync successful!';

  @override
  String get syncFailed => 'Sync failed…';

  @override
  String get markedThreadRead => 'The thread was marked as read';

  @override
  String get accountType => 'Account type';

  @override
  String get whoAreYou => 'Who are you?';

  @override
  String get whoAreYouSubtitle => 'Select your profile to continue';

  @override
  String get loginStudentAccount => 'I\'m a student';

  @override
  String get loginStudentAccountSubtitle =>
      'Access your timetable, homework and grades';

  @override
  String get loginParentAccount => 'I\'m a parent';

  @override
  String get loginParentAccountSubtitle =>
      'Follow your child\'s schooling day to day';

  @override
  String get loginMethodsTitle => 'How would you like to log in?';

  @override
  String get loginMethodsSubtitle => 'Choose whichever method suits you best';

  @override
  String get loginAlternativeLabel => 'Other methods';

  @override
  String get loginDemoLabel => 'Demo';

  @override
  String get loginLocate => 'Locate your school';

  @override
  String get loginLocateSubtitle => 'We\'ll suggest nearby schools';

  @override
  String get loginLocateHint => 'Search for your school\'s city';

  @override
  String get loginLocateEmpty => 'No city found';

  @override
  String get loginSchool => 'Pick your school';

  @override
  String get loginSchoolSubtitle => 'Here are the closest schools';

  @override
  String get loginSchoolHint => 'Search for your school';

  @override
  String get loginQrCode => 'QR Code';

  @override
  String get loginQrCodeSubtitle =>
      'Scan a QR Code from your computer that\'s already logged into PRONOTE';

  @override
  String get loginQrCodeGallery => 'Scan from a picture';

  @override
  String get loginUrl => 'School PRONOTE URL';

  @override
  String get loginUrlSubtitle =>
      'Enter the URL to your PRONOTE instance to login';

  @override
  String get loginUrlHint => 'https://demo.index-education.net/pronote';

  @override
  String get loginToAccount => 'Connect to your account';

  @override
  String get loginWebviewSubtitle =>
      'Follow the instructions on your school\'s page';

  @override
  String get loginPasswordSubtitle => 'Enter your username and password';

  @override
  String get loginConfirmTitle => 'Last step';

  @override
  String get loginConfirmSubtitle => 'Check the information before logging in';

  @override
  String get loginWorkspaceUnavailable => 'Not offered by this school';

  @override
  String get loginButton => 'Login';

  @override
  String get activateCas => 'Connect via your school portal';

  @override
  String get loginDemo => 'Demo account';

  @override
  String get loginDemoSubtitle =>
      'Login to a test account to explore the app and its features';

  @override
  String get autoLogin => 'Auto-login';

  @override
  String get autoLoginSubtitle =>
      'Marks this account to open upon the start of the app';

  @override
  String get secureStore => 'Secure store';

  @override
  String get secureStoreSubtitle =>
      'Asks for biometrics each time a new connection to this account is made';

  @override
  String get chooseAnAccount => 'Change account';

  @override
  String get chooseAnAccountSubtitle => 'Change account or add one';

  @override
  String get addAnAccount => 'Add account';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get accounts => 'Accounts';

  @override
  String get renameAccount => 'Give your account a new name';

  @override
  String get loginUsername => 'Username';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginPinCode => 'PIN code';

  @override
  String get loginPinCodeSubtitle =>
      'Please enter your PIN code to connect to your PRONOTE account';

  @override
  String get seeMeal => 'See the menu';

  @override
  String get classContents => 'Class properties';

  @override
  String get threadMissing =>
      'Could not load thread data, try reloading the page.';

  @override
  String get showProfilePicture => 'Show profile picture';

  @override
  String get showProfilePictureDescription =>
      'Whether to display profile pictures in the home page';

  @override
  String given(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat(
      'EEEE d MMM',
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return 'Given $dateString';
  }

  @override
  String get pullToRefresh => 'Pull to refresh';

  @override
  String get refreshing => 'Refreshing…';

  @override
  String resourceTimetable(String resource) {
    return 'Timetable ($resource)';
  }
}
