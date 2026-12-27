// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get theme => 'Thème';

  @override
  String get appearance => 'Apparence';

  @override
  String get themeCoral => 'Corail';

  @override
  String get themeGreen => 'Vert';

  @override
  String get themeTeal => 'Sarcelle';

  @override
  String get themePurple => 'Violet';

  @override
  String get themeBlue => 'Bleu';

  @override
  String get themeAmber => 'Ambre';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get tomorrow => 'Demain';

  @override
  String get yesterday => 'Hier';

  @override
  String get anErrorOccurred => 'Une erreur s\'est produite';

  @override
  String get errorNoConnection => 'Pas de connexion';

  @override
  String get errorNoConnectionSubtitle =>
      'Vérifie ta connexion internet puis réessaie';

  @override
  String get errorCredentials => 'Identifiants invalides';

  @override
  String get errorCredentialsSubtitle =>
      'Reconnecte ton compte depuis les paramètres';

  @override
  String get errorPronote => 'Pronote a refusé la requête';

  @override
  String get cancel => 'Annuler';

  @override
  String get validate => 'Valider';

  @override
  String get retry => 'Réessayer';

  @override
  String get home => 'Accueil';

  @override
  String get timetable => 'Cours';

  @override
  String get grades => 'Notes';

  @override
  String get homeworks => 'Devoirs';

  @override
  String get communication => 'Réception';

  @override
  String get homeShowMore => 'Voir plus';

  @override
  String get homeAttendance => 'Vie Scolaire';

  @override
  String get homeExams => 'Évaluations';

  @override
  String homeHiName(Object name) {
    return 'Salut, $name !';
  }

  @override
  String get absenceNotJustified => 'Absence non justifiée';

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

    return '$dateString de $startTimeString à $endTimeString';
  }

  @override
  String get fieldNotFilled => 'Non renseigné';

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
  String get latestGrades => 'Dernières notes';

  @override
  String get services => 'Matières';

  @override
  String gradeOf(Object service) {
    return 'Note de $service';
  }

  @override
  String get averageSelf => 'Moy. générale';

  @override
  String get selfServiceAverage => 'Moy. de la matière';

  @override
  String get averageClass => 'Moy. classe';

  @override
  String get coefficient => 'Coefficient';

  @override
  String get detailsAllExams => 'Toutes les évaluations';

  @override
  String get gradeCount => 'Nombre de notes';

  @override
  String get youGot => 'Tu as eu';

  @override
  String get bestGrade => 'Meilleure note';

  @override
  String get worstGrade => 'Note la plus basse';

  @override
  String get gradeAbsent => 'Abs';

  @override
  String get gradeAbsentZero => 'Abs (0)';

  @override
  String get gradeNotHanded => 'NR';

  @override
  String get gradeNotHandedZero => 'NR (0)';

  @override
  String get gradeExemption => 'Disp';

  @override
  String get gradeNotGraded => 'Non noté';

  @override
  String get gradeInapt => 'Inapte';

  @override
  String get gradeCongratulations => 'Félicitations';

  @override
  String gradeCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '$count note',
      zero: 'Pas de notes',
    );
    return '$_temp0';
  }

  @override
  String get gradesReport => 'Bulletin';

  @override
  String get classGradesReport => 'Bulletin de classe';

  @override
  String get reportUnpublished => 'Bulletin non publié';

  @override
  String get reportComment => 'Appréciations';

  @override
  String get reportOtherSubjects => 'Autres matières';

  @override
  String reportCoefficient(Object value) {
    return 'Coeff. $value';
  }

  @override
  String get gradeMin => 'Min.';

  @override
  String get gradeMax => 'Max.';

  @override
  String get noCourseToday => 'Tu n\'as pas de cours,\nprofite bien !';

  @override
  String get lunch => 'Bon appétit !';

  @override
  String gap(Object duration) {
    return '$duration de libre';
  }

  @override
  String get detention => 'Retenue';

  @override
  String get pedagogicalActivity => 'Activité pédagogique';

  @override
  String get noSubject => 'Matière inconnue';

  @override
  String get contentTeachers => 'Enseignants';

  @override
  String get contentPersonal => 'Personnels';

  @override
  String get contentClassrooms => 'Salles de classe';

  @override
  String get contentVirtualClassrooms => 'Classes virtuelles';

  @override
  String get contentClassGroups => 'Groupes';

  @override
  String get contentClasses => 'Classes';

  @override
  String get contentUnknowns => 'Inconnus';

  @override
  String recipient(Object recipient) {
    return 'À $recipient';
  }

  @override
  String get self => 'moi';

  @override
  String get nominativePoll => 'sondage nominatif';

  @override
  String get anonymousPoll => 'sondage anonyme';

  @override
  String get raMessage => 'J\'ai pris connaissance de cette information';

  @override
  String get couldNotLoad => 'L\'instance m\'a pas pu être chargée…';

  @override
  String get instanceName => 'Nom d\'instance';

  @override
  String instanceNameValue(Object loginName, Object mainName) {
    return '$mainName ($loginName quand déconnecté)';
  }

  @override
  String get remoteVersion => 'Version de l\'instance';

  @override
  String get remoteYear => 'Année';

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
  String get remotePeriods => 'Périodes';

  @override
  String get virtualClassroom => 'Visio';

  @override
  String get homeworkDoneStudent => 'J\'ai terminé';

  @override
  String get homeworkNotDoneStudent => 'Je n\'ai pas terminé';

  @override
  String get homeworkDoneParent => 'Fait';

  @override
  String get homeworkNotDoneParent => 'Non fait';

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
  String get homeworkAttachments => 'Pièces jointes';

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

    return 'Donné le $givenString pour le $deadlineString';
  }

  @override
  String get homeworkDifficulty => 'Difficulté';

  @override
  String get homeworkRenderPronote => 'À rendre en ligne';

  @override
  String get homeworkRenderNone => 'Rien à rendre';

  @override
  String get homeworkRenderPaper => 'À rendre en main propre';

  @override
  String get homeworkRenderKiosque => 'À rendre au kiosque';

  @override
  String get homeworkRenderPronoteAudio =>
      'Enregistrement audio à rendre en ligne';

  @override
  String get noHomeworkForWeek => 'Pas de travaux à faire pour cette semaine !';

  @override
  String get homeworkRenderLabel => 'Restitution';

  @override
  String homeworkAttachmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pièces jointes',
      one: '1 pièce jointe',
    );
    return '$_temp0';
  }

  @override
  String get homeworkUpdateFailed => 'Impossible de mettre à jour le devoir';

  @override
  String get appSettings => 'Paramètres de l\'application';

  @override
  String get goToAppSettings =>
      'Naviguer vers les paramètres de l\'application';

  @override
  String get deviceTheme => 'Utiliser le thème de l\'appareil';

  @override
  String get deviceThemeDescription =>
      'Le thème utilisé dans l\'application changera selon ton fond d\'écran';

  @override
  String get network => 'Réseau';

  @override
  String get reconnectAccount => 'Reconnecter le compte';

  @override
  String get sendNavigationRequests => 'Envoyer les requêtes de navigation';

  @override
  String get sendNavigationRequestsSubtitle =>
      'Quand désactivée, des gains de vitesse peuvent être observés (diverge du fonctionnement de l\'application officielle)';

  @override
  String get noMenuForToday => 'Pas de menu pour aujourd\'hui !';

  @override
  String get menu => 'Menu';

  @override
  String lunchFor(DateTime day) {
    final intl.DateFormat dayDateFormat = intl.DateFormat('dd/MM', localeName);
    final String dayString = dayDateFormat.format(day);

    return 'Déjeuner du $dayString';
  }

  @override
  String dinnerFor(DateTime day) {
    final intl.DateFormat dayDateFormat = intl.DateFormat('dd/MM', localeName);
    final String dayString = dayDateFormat.format(day);

    return 'Dinner du $dayString';
  }

  @override
  String get defaultConfig => 'Configuration par défaut';

  @override
  String get breakConfig => 'Récréation';

  @override
  String get transferConfig => 'Interclasse';

  @override
  String get afterClassConfig => 'Après les cours';

  @override
  String get beforeClassConfig => 'Avant les cours';

  @override
  String get lunchConfig => 'Demi-pension';

  @override
  String get pauseConfig => 'Étude';

  @override
  String get classConfig => 'Cours';

  @override
  String get no => 'Non';

  @override
  String get yes => 'Oui';

  @override
  String get veryFavorable => 'Très favorable';

  @override
  String get veryFavorableAbbr => 'T. fav.';

  @override
  String get favorable => 'Favorable';

  @override
  String get favorableAbbr => 'Fav.';

  @override
  String get reserved => 'Réservé';

  @override
  String get reservedAbbr => 'Rés.';

  @override
  String get unfavorable => 'Défavorable';

  @override
  String get unfavorableAbbr => 'Déf.';

  @override
  String get none => 'Aucun';

  @override
  String get boardOpinion => 'Avis du conseil de classe';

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
      'La page de communication sera disponible dans une prochaine mise à jour';

  @override
  String get communicationSearchHint => 'Rechercher les fils';

  @override
  String get communicationDiscussions => 'Discussions';

  @override
  String get communicationNews => 'Informations';

  @override
  String get communicationPolls => 'Sondages';

  @override
  String get communicationUnreadOnly => 'Non lus';

  @override
  String get communicationNoResults => 'Aucun résultat';

  @override
  String get discussionReplyHint => 'Écrire une réponse';

  @override
  String get application => 'Application';

  @override
  String get about => 'À propos';

  @override
  String get appName => 'ANTINOTE';

  @override
  String get appLegalese =>
      'L\'application ANTINOTE est libre et gratuite, disponible sous la license MIT. Nous rendons disponibles de nouvelles fonctionnalité grâce à une connection à votre compte PRONOTE. Nous ne sommes en aucun cas lié à Index-Education et nous ne proposons aucune garantie d\'aucune sorte quant à l\'utilisation du logiciel. Fait avec ❤ par l\'équipe ANTINOTE';

  @override
  String get openAccountSettings => 'Ouvrir les paramètres du compte';

  @override
  String get homeworksNotificationDescription =>
      'Notification quand un nouveau devoir est publié';

  @override
  String newHomework(String subject, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$subject → $dateString';
  }

  @override
  String get accountSyncSettings => 'Synchronisation en arrière-plan';

  @override
  String get accountSyncSettingsSubtitle =>
      'Choisis ce que tu veux synchroniser en arrière-plan';

  @override
  String get accountNotFound => 'Compte non trouvé…';

  @override
  String get calendarSync => 'Calendrier';

  @override
  String get calendarSyncSubtitle =>
      'Synchronise votre emploi du temps avec le calendrier de votre téléphone et le met à jour en arrière-plan';

  @override
  String get timetableSync => 'Modifications dans l\'emploi du temps';

  @override
  String get timetableSyncSubtitle =>
      'Informe lorsque des modifications sont faites sur l\'emploi du temps';

  @override
  String get newsSync => 'Annonces';

  @override
  String get newsSyncSubtitle =>
      'Quand vous recevez une information ou un sondage';

  @override
  String get discussionSync => 'Messages privés';

  @override
  String get discussionSyncSubtitle =>
      'Dès la réception d\'un message de discussion';

  @override
  String get homeworkSync => 'Travaux à faire';

  @override
  String get homeworkSyncSubtitle =>
      'À la publication de nouveaux travaux à faire';

  @override
  String get gradeSync => 'Notes';

  @override
  String get gradeSyncSubtitle => 'Quand une nouvelle note est publiée';

  @override
  String get menuSync => 'Menus';

  @override
  String get menuSyncSubtitle =>
      'Envoyée au temps du midi pour vous informer du menu du jour';

  @override
  String get sync => 'Synchroniser';

  @override
  String get syncing => 'Synchronisation…';

  @override
  String get syncSuccessful => 'Synchronisation réussie !';

  @override
  String get syncFailed => 'Synchronisation échouée…';

  @override
  String get markedThreadRead => 'Le fil a été marqué comme lu';

  @override
  String get accountType => 'Type de compte';

  @override
  String get whoAreYou => 'Qui es tu ?';

  @override
  String get whoAreYouSubtitle => 'Sélectionne ton profil pour continuer';

  @override
  String get loginStudentAccount => 'Je suis un élève';

  @override
  String get loginStudentAccountSubtitle =>
      'Accède à ton emploi du temps, tes devoirs et tes notes';

  @override
  String get loginParentAccount => 'Je suis un parent';

  @override
  String get loginParentAccountSubtitle =>
      'Suis la scolarité de ton enfant au quotidien';

  @override
  String get loginMethodsTitle => 'Comment te connecter ?';

  @override
  String get loginMethodsSubtitle =>
      'Choisis la méthode la plus simple pour toi';

  @override
  String get loginAlternativeLabel => 'Autres méthodes';

  @override
  String get loginDemoLabel => 'Démo';

  @override
  String get loginLocate => 'Localise ton établissement';

  @override
  String get loginLocateSubtitle => 'Nous suggérerons les écoles environnantes';

  @override
  String get loginLocateHint => 'Rentre l\'adresse de sa ville';

  @override
  String get loginLocateEmpty => 'Aucune ville trouvée';

  @override
  String get loginSchool => 'Choisis ton établissement';

  @override
  String get loginSchoolSubtitle => 'Voici les établissements les plus proches';

  @override
  String get loginSchoolHint => 'Recherche ton établissement';

  @override
  String get loginQrCode => 'Scanne un QR code';

  @override
  String get loginQrCodeSubtitle =>
      'Scanne un QR code depuis un ordinateur déjà connecté à PRONOTE';

  @override
  String get loginQrCodeGallery => 'Scanner depuis une image';

  @override
  String get loginUrl => 'URL de ton établissement';

  @override
  String get loginUrlSubtitle =>
      'Tu la trouveras dans la barre d\'adresse de ton espace PRONOTE';

  @override
  String get loginUrlHint => 'https://demo.index-education.net/pronote';

  @override
  String get loginToAccount => 'Connecte toi à ton compte';

  @override
  String get loginWebviewSubtitle =>
      'Suis les instructions sur la page de ton établissement';

  @override
  String get loginPasswordSubtitle =>
      'Renseigne ton identifiant et ton mot de passe';

  @override
  String get loginConfirmTitle => 'Dernière étape';

  @override
  String get loginConfirmSubtitle =>
      'Vérifie les informations avant de te connecter';

  @override
  String get loginWorkspaceUnavailable => 'Non proposé par cet établissement';

  @override
  String get loginButton => 'Me connecter';

  @override
  String get activateCas => 'Me connecter via ENT';

  @override
  String get loginDemo => 'Compte de démonstration';

  @override
  String get loginDemoSubtitle =>
      'Connecte toi à un compte de test pour explorer l\'application et ses fonctionnalités';

  @override
  String get autoLogin => 'Connexion automatique';

  @override
  String get autoLoginSubtitle =>
      'Sélectionne ce compte dès l\'ouverture de l\'application';

  @override
  String get secureStore => 'Chiffrage du compte';

  @override
  String get secureStoreSubtitle =>
      'Demande votre biométrie pour se connecter au compte';

  @override
  String get chooseAnAccount => 'Changer de compte';

  @override
  String get chooseAnAccountSubtitle => 'Changer de compte ou en ajouter un';

  @override
  String get addAnAccount => 'Ajouter un compte';

  @override
  String get deleteAccount => 'Supprimer';

  @override
  String get accounts => 'Comptes';

  @override
  String get renameAccount => 'Propose un autre nom pour ton compte';

  @override
  String get loginUsername => 'Identifiant';

  @override
  String get loginPassword => 'Mot de passe';

  @override
  String get loginPinCode => 'Code PIN';

  @override
  String get loginPinCodeSubtitle =>
      'Veuillez rentrer votre code PIN vous connecter à votre compte PRONOTE';

  @override
  String get seeMeal => 'Voir le menu';

  @override
  String get classContents => 'Propriétés du cours';

  @override
  String get threadMissing =>
      'Données du fil introuvables, essayez de recharger la page.';

  @override
  String get showProfilePicture => 'Montrer les photos de profile';

  @override
  String get showProfilePictureDescription =>
      'Afficher ou non les photos de profile dans la page d\'accueil';

  @override
  String given(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat(
      'EEEE d MMM',
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return 'Donné $dateString';
  }

  @override
  String get pullToRefresh => 'Tirer pour actualiser';

  @override
  String get refreshing => 'Actualisation…';

  @override
  String resourceTimetable(String resource) {
    return 'Cours ($resource)';
  }
}
