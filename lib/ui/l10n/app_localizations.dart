import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @theme.
  ///
  /// In fr, this message translates to:
  /// **'Thème'**
  String get theme;

  /// No description provided for @appearance.
  ///
  /// In fr, this message translates to:
  /// **'Apparence'**
  String get appearance;

  /// No description provided for @themeCoral.
  ///
  /// In fr, this message translates to:
  /// **'Corail'**
  String get themeCoral;

  /// No description provided for @themeGreen.
  ///
  /// In fr, this message translates to:
  /// **'Vert'**
  String get themeGreen;

  /// No description provided for @themeTeal.
  ///
  /// In fr, this message translates to:
  /// **'Sarcelle'**
  String get themeTeal;

  /// No description provided for @themePurple.
  ///
  /// In fr, this message translates to:
  /// **'Violet'**
  String get themePurple;

  /// No description provided for @themeBlue.
  ///
  /// In fr, this message translates to:
  /// **'Bleu'**
  String get themeBlue;

  /// No description provided for @themeAmber.
  ///
  /// In fr, this message translates to:
  /// **'Ambre'**
  String get themeAmber;

  /// No description provided for @today.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get today;

  /// No description provided for @tomorrow.
  ///
  /// In fr, this message translates to:
  /// **'Demain'**
  String get tomorrow;

  /// No description provided for @yesterday.
  ///
  /// In fr, this message translates to:
  /// **'Hier'**
  String get yesterday;

  /// No description provided for @anErrorOccurred.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur s\'est produite'**
  String get anErrorOccurred;

  /// No description provided for @errorNoConnection.
  ///
  /// In fr, this message translates to:
  /// **'Pas de connexion'**
  String get errorNoConnection;

  /// No description provided for @errorNoConnectionSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie ta connexion internet puis réessaie'**
  String get errorNoConnectionSubtitle;

  /// No description provided for @errorCredentials.
  ///
  /// In fr, this message translates to:
  /// **'Identifiants invalides'**
  String get errorCredentials;

  /// No description provided for @errorCredentialsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Reconnecte ton compte depuis les paramètres'**
  String get errorCredentialsSubtitle;

  /// No description provided for @errorPronote.
  ///
  /// In fr, this message translates to:
  /// **'Pronote a refusé la requête'**
  String get errorPronote;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @validate.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get validate;

  /// No description provided for @retry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get retry;

  /// No description provided for @home.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get home;

  /// No description provided for @timetable.
  ///
  /// In fr, this message translates to:
  /// **'Cours'**
  String get timetable;

  /// No description provided for @grades.
  ///
  /// In fr, this message translates to:
  /// **'Notes'**
  String get grades;

  /// No description provided for @homeworks.
  ///
  /// In fr, this message translates to:
  /// **'Devoirs'**
  String get homeworks;

  /// No description provided for @communication.
  ///
  /// In fr, this message translates to:
  /// **'Réception'**
  String get communication;

  /// No description provided for @homeShowMore.
  ///
  /// In fr, this message translates to:
  /// **'Voir plus'**
  String get homeShowMore;

  /// No description provided for @homeAttendance.
  ///
  /// In fr, this message translates to:
  /// **'Vie Scolaire'**
  String get homeAttendance;

  /// No description provided for @homeExams.
  ///
  /// In fr, this message translates to:
  /// **'Évaluations'**
  String get homeExams;

  /// No description provided for @homeHiName.
  ///
  /// In fr, this message translates to:
  /// **'Salut, {name} !'**
  String homeHiName(Object name);

  /// No description provided for @absenceNotJustified.
  ///
  /// In fr, this message translates to:
  /// **'Absence non justifiée'**
  String get absenceNotJustified;

  /// No description provided for @absenceDuration.
  ///
  /// In fr, this message translates to:
  /// **'{date} de {startTime} à {endTime}'**
  String absenceDuration(DateTime date, DateTime startTime, DateTime endTime);

  /// No description provided for @fieldNotFilled.
  ///
  /// In fr, this message translates to:
  /// **'Non renseigné'**
  String get fieldNotFilled;

  /// No description provided for @classTiming.
  ///
  /// In fr, this message translates to:
  /// **'{startTime} - {endTime}'**
  String classTiming(DateTime startTime, DateTime endTime);

  /// No description provided for @classTimingDuration.
  ///
  /// In fr, this message translates to:
  /// **'{startTime} - {endTime} ({duration})'**
  String classTimingDuration(
    DateTime startTime,
    DateTime endTime,
    String duration,
  );

  /// No description provided for @latestGrades.
  ///
  /// In fr, this message translates to:
  /// **'Dernières notes'**
  String get latestGrades;

  /// No description provided for @services.
  ///
  /// In fr, this message translates to:
  /// **'Matières'**
  String get services;

  /// No description provided for @gradeOf.
  ///
  /// In fr, this message translates to:
  /// **'Note de {service}'**
  String gradeOf(Object service);

  /// No description provided for @averageSelf.
  ///
  /// In fr, this message translates to:
  /// **'Moy. générale'**
  String get averageSelf;

  /// No description provided for @selfServiceAverage.
  ///
  /// In fr, this message translates to:
  /// **'Moy. de la matière'**
  String get selfServiceAverage;

  /// No description provided for @averageClass.
  ///
  /// In fr, this message translates to:
  /// **'Moy. classe'**
  String get averageClass;

  /// No description provided for @coefficient.
  ///
  /// In fr, this message translates to:
  /// **'Coefficient'**
  String get coefficient;

  /// No description provided for @detailsAllExams.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les évaluations'**
  String get detailsAllExams;

  /// No description provided for @gradeCount.
  ///
  /// In fr, this message translates to:
  /// **'Nombre de notes'**
  String get gradeCount;

  /// No description provided for @youGot.
  ///
  /// In fr, this message translates to:
  /// **'Tu as eu'**
  String get youGot;

  /// No description provided for @bestGrade.
  ///
  /// In fr, this message translates to:
  /// **'Meilleure note'**
  String get bestGrade;

  /// No description provided for @worstGrade.
  ///
  /// In fr, this message translates to:
  /// **'Note la plus basse'**
  String get worstGrade;

  /// No description provided for @gradeAbsent.
  ///
  /// In fr, this message translates to:
  /// **'Abs'**
  String get gradeAbsent;

  /// No description provided for @gradeAbsentZero.
  ///
  /// In fr, this message translates to:
  /// **'Abs (0)'**
  String get gradeAbsentZero;

  /// No description provided for @gradeNotHanded.
  ///
  /// In fr, this message translates to:
  /// **'NR'**
  String get gradeNotHanded;

  /// No description provided for @gradeNotHandedZero.
  ///
  /// In fr, this message translates to:
  /// **'NR (0)'**
  String get gradeNotHandedZero;

  /// No description provided for @gradeExemption.
  ///
  /// In fr, this message translates to:
  /// **'Disp'**
  String get gradeExemption;

  /// No description provided for @gradeNotGraded.
  ///
  /// In fr, this message translates to:
  /// **'Non noté'**
  String get gradeNotGraded;

  /// No description provided for @gradeInapt.
  ///
  /// In fr, this message translates to:
  /// **'Inapte'**
  String get gradeInapt;

  /// No description provided for @gradeCongratulations.
  ///
  /// In fr, this message translates to:
  /// **'Félicitations'**
  String get gradeCongratulations;

  /// No description provided for @gradeCountShort.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Pas de notes} one{{count} note} other{{count} notes}}'**
  String gradeCountShort(int count);

  /// No description provided for @gradesReport.
  ///
  /// In fr, this message translates to:
  /// **'Bulletin'**
  String get gradesReport;

  /// No description provided for @classGradesReport.
  ///
  /// In fr, this message translates to:
  /// **'Bulletin de classe'**
  String get classGradesReport;

  /// No description provided for @reportUnpublished.
  ///
  /// In fr, this message translates to:
  /// **'Bulletin non publié'**
  String get reportUnpublished;

  /// No description provided for @reportComment.
  ///
  /// In fr, this message translates to:
  /// **'Appréciations'**
  String get reportComment;

  /// No description provided for @reportOtherSubjects.
  ///
  /// In fr, this message translates to:
  /// **'Autres matières'**
  String get reportOtherSubjects;

  /// No description provided for @reportCoefficient.
  ///
  /// In fr, this message translates to:
  /// **'Coeff. {value}'**
  String reportCoefficient(Object value);

  /// No description provided for @gradeMin.
  ///
  /// In fr, this message translates to:
  /// **'Min.'**
  String get gradeMin;

  /// No description provided for @gradeMax.
  ///
  /// In fr, this message translates to:
  /// **'Max.'**
  String get gradeMax;

  /// No description provided for @noCourseToday.
  ///
  /// In fr, this message translates to:
  /// **'Tu n\'as pas de cours,\nprofite bien !'**
  String get noCourseToday;

  /// No description provided for @lunch.
  ///
  /// In fr, this message translates to:
  /// **'Bon appétit !'**
  String get lunch;

  /// No description provided for @gap.
  ///
  /// In fr, this message translates to:
  /// **'{duration} de libre'**
  String gap(Object duration);

  /// No description provided for @detention.
  ///
  /// In fr, this message translates to:
  /// **'Retenue'**
  String get detention;

  /// No description provided for @pedagogicalActivity.
  ///
  /// In fr, this message translates to:
  /// **'Activité pédagogique'**
  String get pedagogicalActivity;

  /// No description provided for @noSubject.
  ///
  /// In fr, this message translates to:
  /// **'Matière inconnue'**
  String get noSubject;

  /// No description provided for @contentTeachers.
  ///
  /// In fr, this message translates to:
  /// **'Enseignants'**
  String get contentTeachers;

  /// No description provided for @contentPersonal.
  ///
  /// In fr, this message translates to:
  /// **'Personnels'**
  String get contentPersonal;

  /// No description provided for @contentClassrooms.
  ///
  /// In fr, this message translates to:
  /// **'Salles de classe'**
  String get contentClassrooms;

  /// No description provided for @contentVirtualClassrooms.
  ///
  /// In fr, this message translates to:
  /// **'Classes virtuelles'**
  String get contentVirtualClassrooms;

  /// No description provided for @contentClassGroups.
  ///
  /// In fr, this message translates to:
  /// **'Groupes'**
  String get contentClassGroups;

  /// No description provided for @contentClasses.
  ///
  /// In fr, this message translates to:
  /// **'Classes'**
  String get contentClasses;

  /// No description provided for @contentUnknowns.
  ///
  /// In fr, this message translates to:
  /// **'Inconnus'**
  String get contentUnknowns;

  /// No description provided for @recipient.
  ///
  /// In fr, this message translates to:
  /// **'À {recipient}'**
  String recipient(Object recipient);

  /// No description provided for @self.
  ///
  /// In fr, this message translates to:
  /// **'moi'**
  String get self;

  /// No description provided for @nominativePoll.
  ///
  /// In fr, this message translates to:
  /// **'sondage nominatif'**
  String get nominativePoll;

  /// No description provided for @anonymousPoll.
  ///
  /// In fr, this message translates to:
  /// **'sondage anonyme'**
  String get anonymousPoll;

  /// No description provided for @raMessage.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai pris connaissance de cette information'**
  String get raMessage;

  /// No description provided for @couldNotLoad.
  ///
  /// In fr, this message translates to:
  /// **'L\'instance m\'a pas pu être chargée…'**
  String get couldNotLoad;

  /// No description provided for @instanceName.
  ///
  /// In fr, this message translates to:
  /// **'Nom d\'instance'**
  String get instanceName;

  /// No description provided for @instanceNameValue.
  ///
  /// In fr, this message translates to:
  /// **'{mainName} ({loginName} quand déconnecté)'**
  String instanceNameValue(Object loginName, Object mainName);

  /// No description provided for @remoteVersion.
  ///
  /// In fr, this message translates to:
  /// **'Version de l\'instance'**
  String get remoteVersion;

  /// No description provided for @remoteYear.
  ///
  /// In fr, this message translates to:
  /// **'Année'**
  String get remoteYear;

  /// No description provided for @remoteYearSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'{start} ➔ {end}'**
  String remoteYearSubtitle(DateTime start, DateTime end);

  /// No description provided for @remotePeriods.
  ///
  /// In fr, this message translates to:
  /// **'Périodes'**
  String get remotePeriods;

  /// No description provided for @virtualClassroom.
  ///
  /// In fr, this message translates to:
  /// **'Visio'**
  String get virtualClassroom;

  /// No description provided for @homeworkDoneStudent.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai terminé'**
  String get homeworkDoneStudent;

  /// No description provided for @homeworkNotDoneStudent.
  ///
  /// In fr, this message translates to:
  /// **'Je n\'ai pas terminé'**
  String get homeworkNotDoneStudent;

  /// No description provided for @homeworkDoneParent.
  ///
  /// In fr, this message translates to:
  /// **'Fait'**
  String get homeworkDoneParent;

  /// No description provided for @homeworkNotDoneParent.
  ///
  /// In fr, this message translates to:
  /// **'Non fait'**
  String get homeworkNotDoneParent;

  /// No description provided for @weekRange.
  ///
  /// In fr, this message translates to:
  /// **'{weekStart} – {weekEnd}'**
  String weekRange(DateTime weekStart, DateTime weekEnd);

  /// No description provided for @homeworkDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get homeworkDescription;

  /// No description provided for @homeworkAttachments.
  ///
  /// In fr, this message translates to:
  /// **'Pièces jointes'**
  String get homeworkAttachments;

  /// No description provided for @givenTheForThe.
  ///
  /// In fr, this message translates to:
  /// **'Donné le {given} pour le {deadline}'**
  String givenTheForThe(DateTime given, DateTime deadline);

  /// No description provided for @homeworkDifficulty.
  ///
  /// In fr, this message translates to:
  /// **'Difficulté'**
  String get homeworkDifficulty;

  /// No description provided for @homeworkRenderPronote.
  ///
  /// In fr, this message translates to:
  /// **'À rendre en ligne'**
  String get homeworkRenderPronote;

  /// No description provided for @homeworkRenderNone.
  ///
  /// In fr, this message translates to:
  /// **'Rien à rendre'**
  String get homeworkRenderNone;

  /// No description provided for @homeworkRenderPaper.
  ///
  /// In fr, this message translates to:
  /// **'À rendre en main propre'**
  String get homeworkRenderPaper;

  /// No description provided for @homeworkRenderKiosque.
  ///
  /// In fr, this message translates to:
  /// **'À rendre au kiosque'**
  String get homeworkRenderKiosque;

  /// No description provided for @homeworkRenderPronoteAudio.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrement audio à rendre en ligne'**
  String get homeworkRenderPronoteAudio;

  /// No description provided for @noHomeworkForWeek.
  ///
  /// In fr, this message translates to:
  /// **'Pas de travaux à faire pour cette semaine !'**
  String get noHomeworkForWeek;

  /// No description provided for @homeworkRenderLabel.
  ///
  /// In fr, this message translates to:
  /// **'Restitution'**
  String get homeworkRenderLabel;

  /// No description provided for @homeworkAttachmentsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 pièce jointe} other{{count} pièces jointes}}'**
  String homeworkAttachmentsCount(int count);

  /// No description provided for @homeworkUpdateFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de mettre à jour le devoir'**
  String get homeworkUpdateFailed;

  /// No description provided for @appSettings.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres de l\'application'**
  String get appSettings;

  /// No description provided for @goToAppSettings.
  ///
  /// In fr, this message translates to:
  /// **'Naviguer vers les paramètres de l\'application'**
  String get goToAppSettings;

  /// No description provided for @deviceTheme.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser le thème de l\'appareil'**
  String get deviceTheme;

  /// No description provided for @deviceThemeDescription.
  ///
  /// In fr, this message translates to:
  /// **'Le thème utilisé dans l\'application changera selon ton fond d\'écran'**
  String get deviceThemeDescription;

  /// No description provided for @network.
  ///
  /// In fr, this message translates to:
  /// **'Réseau'**
  String get network;

  /// No description provided for @reconnectAccount.
  ///
  /// In fr, this message translates to:
  /// **'Reconnecter le compte'**
  String get reconnectAccount;

  /// No description provided for @sendNavigationRequests.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer les requêtes de navigation'**
  String get sendNavigationRequests;

  /// No description provided for @sendNavigationRequestsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Quand désactivée, des gains de vitesse peuvent être observés (diverge du fonctionnement de l\'application officielle)'**
  String get sendNavigationRequestsSubtitle;

  /// No description provided for @noMenuForToday.
  ///
  /// In fr, this message translates to:
  /// **'Pas de menu pour aujourd\'hui !'**
  String get noMenuForToday;

  /// No description provided for @menu.
  ///
  /// In fr, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @lunchFor.
  ///
  /// In fr, this message translates to:
  /// **'Déjeuner du {day}'**
  String lunchFor(DateTime day);

  /// No description provided for @dinnerFor.
  ///
  /// In fr, this message translates to:
  /// **'Dinner du {day}'**
  String dinnerFor(DateTime day);

  /// No description provided for @defaultConfig.
  ///
  /// In fr, this message translates to:
  /// **'Configuration par défaut'**
  String get defaultConfig;

  /// No description provided for @breakConfig.
  ///
  /// In fr, this message translates to:
  /// **'Récréation'**
  String get breakConfig;

  /// No description provided for @transferConfig.
  ///
  /// In fr, this message translates to:
  /// **'Interclasse'**
  String get transferConfig;

  /// No description provided for @afterClassConfig.
  ///
  /// In fr, this message translates to:
  /// **'Après les cours'**
  String get afterClassConfig;

  /// No description provided for @beforeClassConfig.
  ///
  /// In fr, this message translates to:
  /// **'Avant les cours'**
  String get beforeClassConfig;

  /// No description provided for @lunchConfig.
  ///
  /// In fr, this message translates to:
  /// **'Demi-pension'**
  String get lunchConfig;

  /// No description provided for @pauseConfig.
  ///
  /// In fr, this message translates to:
  /// **'Étude'**
  String get pauseConfig;

  /// No description provided for @classConfig.
  ///
  /// In fr, this message translates to:
  /// **'Cours'**
  String get classConfig;

  /// No description provided for @no.
  ///
  /// In fr, this message translates to:
  /// **'Non'**
  String get no;

  /// No description provided for @yes.
  ///
  /// In fr, this message translates to:
  /// **'Oui'**
  String get yes;

  /// No description provided for @veryFavorable.
  ///
  /// In fr, this message translates to:
  /// **'Très favorable'**
  String get veryFavorable;

  /// No description provided for @veryFavorableAbbr.
  ///
  /// In fr, this message translates to:
  /// **'T. fav.'**
  String get veryFavorableAbbr;

  /// No description provided for @favorable.
  ///
  /// In fr, this message translates to:
  /// **'Favorable'**
  String get favorable;

  /// No description provided for @favorableAbbr.
  ///
  /// In fr, this message translates to:
  /// **'Fav.'**
  String get favorableAbbr;

  /// No description provided for @reserved.
  ///
  /// In fr, this message translates to:
  /// **'Réservé'**
  String get reserved;

  /// No description provided for @reservedAbbr.
  ///
  /// In fr, this message translates to:
  /// **'Rés.'**
  String get reservedAbbr;

  /// No description provided for @unfavorable.
  ///
  /// In fr, this message translates to:
  /// **'Défavorable'**
  String get unfavorable;

  /// No description provided for @unfavorableAbbr.
  ///
  /// In fr, this message translates to:
  /// **'Déf.'**
  String get unfavorableAbbr;

  /// No description provided for @none.
  ///
  /// In fr, this message translates to:
  /// **'Aucun'**
  String get none;

  /// No description provided for @boardOpinion.
  ///
  /// In fr, this message translates to:
  /// **'Avis du conseil de classe'**
  String get boardOpinion;

  /// No description provided for @shortDate.
  ///
  /// In fr, this message translates to:
  /// **'{date}'**
  String shortDate(DateTime date);

  /// No description provided for @shortWeekday.
  ///
  /// In fr, this message translates to:
  /// **'{date}'**
  String shortWeekday(DateTime date);

  /// No description provided for @monthDay.
  ///
  /// In fr, this message translates to:
  /// **'{date}'**
  String monthDay(DateTime date);

  /// No description provided for @communicationUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'La page de communication sera disponible dans une prochaine mise à jour'**
  String get communicationUnavailable;

  /// No description provided for @communicationSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher les fils'**
  String get communicationSearchHint;

  /// No description provided for @communicationDiscussions.
  ///
  /// In fr, this message translates to:
  /// **'Discussions'**
  String get communicationDiscussions;

  /// No description provided for @communicationNews.
  ///
  /// In fr, this message translates to:
  /// **'Informations'**
  String get communicationNews;

  /// No description provided for @communicationPolls.
  ///
  /// In fr, this message translates to:
  /// **'Sondages'**
  String get communicationPolls;

  /// No description provided for @communicationUnreadOnly.
  ///
  /// In fr, this message translates to:
  /// **'Non lus'**
  String get communicationUnreadOnly;

  /// No description provided for @communicationNoResults.
  ///
  /// In fr, this message translates to:
  /// **'Aucun résultat'**
  String get communicationNoResults;

  /// No description provided for @discussionReplyHint.
  ///
  /// In fr, this message translates to:
  /// **'Écrire une réponse'**
  String get discussionReplyHint;

  /// No description provided for @application.
  ///
  /// In fr, this message translates to:
  /// **'Application'**
  String get application;

  /// No description provided for @about.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get about;

  /// No description provided for @appName.
  ///
  /// In fr, this message translates to:
  /// **'ANTINOTE'**
  String get appName;

  /// No description provided for @appLegalese.
  ///
  /// In fr, this message translates to:
  /// **'L\'application ANTINOTE est libre et gratuite, disponible sous la license MIT. Nous rendons disponibles de nouvelles fonctionnalité grâce à une connection à votre compte PRONOTE. Nous ne sommes en aucun cas lié à Index-Education et nous ne proposons aucune garantie d\'aucune sorte quant à l\'utilisation du logiciel. Fait avec ❤ par l\'équipe ANTINOTE'**
  String get appLegalese;

  /// No description provided for @openAccountSettings.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir les paramètres du compte'**
  String get openAccountSettings;

  /// No description provided for @homeworksNotificationDescription.
  ///
  /// In fr, this message translates to:
  /// **'Notification quand un nouveau devoir est publié'**
  String get homeworksNotificationDescription;

  /// No description provided for @newHomework.
  ///
  /// In fr, this message translates to:
  /// **'{subject} → {date}'**
  String newHomework(String subject, DateTime date);

  /// No description provided for @accountSyncSettings.
  ///
  /// In fr, this message translates to:
  /// **'Synchronisation en arrière-plan'**
  String get accountSyncSettings;

  /// No description provided for @accountSyncSettingsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisis ce que tu veux synchroniser en arrière-plan'**
  String get accountSyncSettingsSubtitle;

  /// No description provided for @accountNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Compte non trouvé…'**
  String get accountNotFound;

  /// No description provided for @calendarSync.
  ///
  /// In fr, this message translates to:
  /// **'Calendrier'**
  String get calendarSync;

  /// No description provided for @calendarSyncSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Synchronise votre emploi du temps avec le calendrier de votre téléphone et le met à jour en arrière-plan'**
  String get calendarSyncSubtitle;

  /// No description provided for @timetableSync.
  ///
  /// In fr, this message translates to:
  /// **'Modifications dans l\'emploi du temps'**
  String get timetableSync;

  /// No description provided for @timetableSyncSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Informe lorsque des modifications sont faites sur l\'emploi du temps'**
  String get timetableSyncSubtitle;

  /// No description provided for @newsSync.
  ///
  /// In fr, this message translates to:
  /// **'Annonces'**
  String get newsSync;

  /// No description provided for @newsSyncSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Quand vous recevez une information ou un sondage'**
  String get newsSyncSubtitle;

  /// No description provided for @discussionSync.
  ///
  /// In fr, this message translates to:
  /// **'Messages privés'**
  String get discussionSync;

  /// No description provided for @discussionSyncSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Dès la réception d\'un message de discussion'**
  String get discussionSyncSubtitle;

  /// No description provided for @homeworkSync.
  ///
  /// In fr, this message translates to:
  /// **'Travaux à faire'**
  String get homeworkSync;

  /// No description provided for @homeworkSyncSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'À la publication de nouveaux travaux à faire'**
  String get homeworkSyncSubtitle;

  /// No description provided for @gradeSync.
  ///
  /// In fr, this message translates to:
  /// **'Notes'**
  String get gradeSync;

  /// No description provided for @gradeSyncSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Quand une nouvelle note est publiée'**
  String get gradeSyncSubtitle;

  /// No description provided for @menuSync.
  ///
  /// In fr, this message translates to:
  /// **'Menus'**
  String get menuSync;

  /// No description provided for @menuSyncSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Envoyée au temps du midi pour vous informer du menu du jour'**
  String get menuSyncSubtitle;

  /// No description provided for @sync.
  ///
  /// In fr, this message translates to:
  /// **'Synchroniser'**
  String get sync;

  /// No description provided for @syncing.
  ///
  /// In fr, this message translates to:
  /// **'Synchronisation…'**
  String get syncing;

  /// No description provided for @syncSuccessful.
  ///
  /// In fr, this message translates to:
  /// **'Synchronisation réussie !'**
  String get syncSuccessful;

  /// No description provided for @syncFailed.
  ///
  /// In fr, this message translates to:
  /// **'Synchronisation échouée…'**
  String get syncFailed;

  /// No description provided for @markedThreadRead.
  ///
  /// In fr, this message translates to:
  /// **'Le fil a été marqué comme lu'**
  String get markedThreadRead;

  /// No description provided for @accountType.
  ///
  /// In fr, this message translates to:
  /// **'Type de compte'**
  String get accountType;

  /// No description provided for @whoAreYou.
  ///
  /// In fr, this message translates to:
  /// **'Qui es tu ?'**
  String get whoAreYou;

  /// No description provided for @whoAreYouSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionne ton profil pour continuer'**
  String get whoAreYouSubtitle;

  /// No description provided for @loginStudentAccount.
  ///
  /// In fr, this message translates to:
  /// **'Je suis un élève'**
  String get loginStudentAccount;

  /// No description provided for @loginStudentAccountSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Accède à ton emploi du temps, tes devoirs et tes notes'**
  String get loginStudentAccountSubtitle;

  /// No description provided for @loginParentAccount.
  ///
  /// In fr, this message translates to:
  /// **'Je suis un parent'**
  String get loginParentAccount;

  /// No description provided for @loginParentAccountSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Suis la scolarité de ton enfant au quotidien'**
  String get loginParentAccountSubtitle;

  /// No description provided for @loginMethodsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Comment te connecter ?'**
  String get loginMethodsTitle;

  /// No description provided for @loginMethodsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisis la méthode la plus simple pour toi'**
  String get loginMethodsSubtitle;

  /// No description provided for @loginAlternativeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Autres méthodes'**
  String get loginAlternativeLabel;

  /// No description provided for @loginDemoLabel.
  ///
  /// In fr, this message translates to:
  /// **'Démo'**
  String get loginDemoLabel;

  /// No description provided for @loginLocate.
  ///
  /// In fr, this message translates to:
  /// **'Localise ton établissement'**
  String get loginLocate;

  /// No description provided for @loginLocateSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Nous suggérerons les écoles environnantes'**
  String get loginLocateSubtitle;

  /// No description provided for @loginLocateHint.
  ///
  /// In fr, this message translates to:
  /// **'Rentre l\'adresse de sa ville'**
  String get loginLocateHint;

  /// No description provided for @loginLocateEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune ville trouvée'**
  String get loginLocateEmpty;

  /// No description provided for @loginSchool.
  ///
  /// In fr, this message translates to:
  /// **'Choisis ton établissement'**
  String get loginSchool;

  /// No description provided for @loginSchoolSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Voici les établissements les plus proches'**
  String get loginSchoolSubtitle;

  /// No description provided for @loginSchoolHint.
  ///
  /// In fr, this message translates to:
  /// **'Recherche ton établissement'**
  String get loginSchoolHint;

  /// No description provided for @loginQrCode.
  ///
  /// In fr, this message translates to:
  /// **'Scanne un QR code'**
  String get loginQrCode;

  /// No description provided for @loginQrCodeSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Scanne un QR code depuis un ordinateur déjà connecté à PRONOTE'**
  String get loginQrCodeSubtitle;

  /// No description provided for @loginQrCodeGallery.
  ///
  /// In fr, this message translates to:
  /// **'Scanner depuis une image'**
  String get loginQrCodeGallery;

  /// No description provided for @loginUrl.
  ///
  /// In fr, this message translates to:
  /// **'URL de ton établissement'**
  String get loginUrl;

  /// No description provided for @loginUrlSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Tu la trouveras dans la barre d\'adresse de ton espace PRONOTE'**
  String get loginUrlSubtitle;

  /// No description provided for @loginUrlHint.
  ///
  /// In fr, this message translates to:
  /// **'https://demo.index-education.net/pronote'**
  String get loginUrlHint;

  /// No description provided for @loginToAccount.
  ///
  /// In fr, this message translates to:
  /// **'Connecte toi à ton compte'**
  String get loginToAccount;

  /// No description provided for @loginWebviewSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Suis les instructions sur la page de ton établissement'**
  String get loginWebviewSubtitle;

  /// No description provided for @loginPasswordSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Renseigne ton identifiant et ton mot de passe'**
  String get loginPasswordSubtitle;

  /// No description provided for @loginConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Dernière étape'**
  String get loginConfirmTitle;

  /// No description provided for @loginConfirmSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie les informations avant de te connecter'**
  String get loginConfirmSubtitle;

  /// No description provided for @loginWorkspaceUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Non proposé par cet établissement'**
  String get loginWorkspaceUnavailable;

  /// No description provided for @loginButton.
  ///
  /// In fr, this message translates to:
  /// **'Me connecter'**
  String get loginButton;

  /// No description provided for @activateCas.
  ///
  /// In fr, this message translates to:
  /// **'Me connecter via ENT'**
  String get activateCas;

  /// No description provided for @loginDemo.
  ///
  /// In fr, this message translates to:
  /// **'Compte de démonstration'**
  String get loginDemo;

  /// No description provided for @loginDemoSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Connecte toi à un compte de test pour explorer l\'application et ses fonctionnalités'**
  String get loginDemoSubtitle;

  /// No description provided for @autoLogin.
  ///
  /// In fr, this message translates to:
  /// **'Connexion automatique'**
  String get autoLogin;

  /// No description provided for @autoLoginSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionne ce compte dès l\'ouverture de l\'application'**
  String get autoLoginSubtitle;

  /// No description provided for @secureStore.
  ///
  /// In fr, this message translates to:
  /// **'Chiffrage du compte'**
  String get secureStore;

  /// No description provided for @secureStoreSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Demande votre biométrie pour se connecter au compte'**
  String get secureStoreSubtitle;

  /// No description provided for @chooseAnAccount.
  ///
  /// In fr, this message translates to:
  /// **'Changer de compte'**
  String get chooseAnAccount;

  /// No description provided for @chooseAnAccountSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Changer de compte ou en ajouter un'**
  String get chooseAnAccountSubtitle;

  /// No description provided for @addAnAccount.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un compte'**
  String get addAnAccount;

  /// No description provided for @deleteAccount.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get deleteAccount;

  /// No description provided for @accounts.
  ///
  /// In fr, this message translates to:
  /// **'Comptes'**
  String get accounts;

  /// No description provided for @renameAccount.
  ///
  /// In fr, this message translates to:
  /// **'Propose un autre nom pour ton compte'**
  String get renameAccount;

  /// No description provided for @loginUsername.
  ///
  /// In fr, this message translates to:
  /// **'Identifiant'**
  String get loginUsername;

  /// No description provided for @loginPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get loginPassword;

  /// No description provided for @loginPinCode.
  ///
  /// In fr, this message translates to:
  /// **'Code PIN'**
  String get loginPinCode;

  /// No description provided for @loginPinCodeSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez rentrer votre code PIN vous connecter à votre compte PRONOTE'**
  String get loginPinCodeSubtitle;

  /// No description provided for @seeMeal.
  ///
  /// In fr, this message translates to:
  /// **'Voir le menu'**
  String get seeMeal;

  /// No description provided for @classContents.
  ///
  /// In fr, this message translates to:
  /// **'Propriétés du cours'**
  String get classContents;

  /// No description provided for @threadMissing.
  ///
  /// In fr, this message translates to:
  /// **'Données du fil introuvables, essayez de recharger la page.'**
  String get threadMissing;

  /// No description provided for @showProfilePicture.
  ///
  /// In fr, this message translates to:
  /// **'Montrer les photos de profile'**
  String get showProfilePicture;

  /// No description provided for @showProfilePictureDescription.
  ///
  /// In fr, this message translates to:
  /// **'Afficher ou non les photos de profile dans la page d\'accueil'**
  String get showProfilePictureDescription;

  /// No description provided for @given.
  ///
  /// In fr, this message translates to:
  /// **'Donné {date}'**
  String given(DateTime date);

  /// No description provided for @pullToRefresh.
  ///
  /// In fr, this message translates to:
  /// **'Tirer pour actualiser'**
  String get pullToRefresh;

  /// No description provided for @refreshing.
  ///
  /// In fr, this message translates to:
  /// **'Actualisation…'**
  String get refreshing;

  /// No description provided for @resourceTimetable.
  ///
  /// In fr, this message translates to:
  /// **'Cours ({resource})'**
  String resourceTimetable(String resource);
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
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
