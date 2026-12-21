// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get navSearch => 'Rechercher';

  @override
  String get navCollection => 'Collection';

  @override
  String get navWishlist => 'Liste de souhaits';

  @override
  String get navStatistics => 'Statistiques';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get searchHint => 'Artiste, album ou label…';

  @override
  String get searchClearTooltip => 'Effacer la recherche';

  @override
  String get searchEmptyTitle => 'Rechercher sur Discogs';

  @override
  String get searchEmptyBody =>
      'Saisissez un artiste, un album ou un nom de label pour rechercher.';

  @override
  String get searchNoResultsTitle => 'Aucun résultat';

  @override
  String get searchNoResultsBody => 'Essayez un autre terme de recherche.';

  @override
  String get searchSelectResultTitle => 'Sélectionner un résultat';

  @override
  String get searchSelectResultBody =>
      'Appuyez sur un résultat pour afficher ses détails.';

  @override
  String get searchFilterRelease => 'Release';

  @override
  String get searchFilterArtist => 'Artiste';

  @override
  String get searchFilterLabel => 'Label';

  @override
  String get filterButtonTooltip => 'Filtrer';

  @override
  String get searchFilterSheetTitle => 'Filtres de recherche';

  @override
  String get searchScopeTitle => 'Rechercher dans';

  @override
  String get sortTitle => 'Trier';

  @override
  String get filtersClearAll => 'Tout effacer';

  @override
  String get filtersApply => 'Appliquer';

  @override
  String get searchSortRelevance => 'Pertinence';

  @override
  String get sortNewestFirst => 'Plus récents d’abord';

  @override
  String get sortOldestFirst => 'Plus anciens d’abord';

  @override
  String get searchVinylOnly => 'Vinyle uniquement';

  @override
  String get searchNoResultsVinylOnlyBody =>
      'Aucun vinyle ne correspond à cette recherche.';

  @override
  String get searchShowAllFormats => 'Afficher tous les formats';

  @override
  String get cachedResultsBanner => 'Affichage des résultats enregistrés';

  @override
  String get collectionSearchHint => 'Rechercher dans la collection…';

  @override
  String get collectionEmptyTitle => 'Votre collection est vide';

  @override
  String get collectionOfflineNote =>
      'Votre collection est enregistrée sur cet appareil et fonctionne sans Internet.';

  @override
  String collectionNoResultsTitle(String query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String get collectionNoResultsBody =>
      'Essayez un artiste ou un titre différent.';

  @override
  String get wishlistSearchHint => 'Rechercher dans la liste de souhaits…';

  @override
  String get wishlistEmptyTitle => 'Votre liste de souhaits est vide';

  @override
  String get wishlistOfflineNote =>
      'Votre liste de souhaits est enregistrée sur cet appareil et fonctionne sans Internet.';

  @override
  String wishlistNoResultsTitle(String query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String get wishlistNoResultsBody =>
      'Essayez un artiste ou un titre différent.';

  @override
  String get addViaSearchHint =>
      'Utilisez l\'onglet Rechercher pour trouver des releases et les ajouter.';

  @override
  String get calculating => 'Calcul en cours…';

  @override
  String get settingsAutoSync => 'Synchroniser automatiquement avec Discogs';

  @override
  String get settingsAutoSyncSubtitle =>
      'Les disques ajoutés à ta collection ou à ta liste de souhaits sont envoyés immédiatement à ton compte Discogs.';

  @override
  String get settingsAutoSyncNeedsAccount =>
      'Connecte ton compte Discogs ci-dessus pour utiliser cette option.';

  @override
  String get settingsAutoSyncTurnedOff =>
      'Désactivé car Discogs a refusé ton jeton. Reconnecte-toi, puis réactive l’option.';

  @override
  String settingsAutoSyncConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoyer $count disques vers Discogs ?',
      one: 'Envoyer 1 disque vers Discogs ?',
    );
    return '$_temp0';
  }

  @override
  String get settingsAutoSyncConfirmBody =>
      'Les disques de ta collection ou de ta liste de souhaits qui ne sont pas encore sur Discogs seront ajoutés à ton compte Discogs. Ceux qui y sont déjà ne sont pas ajoutés deux fois.';

  @override
  String get settingsAutoSyncConfirmAction => 'Activer';

  @override
  String get settingsAutoSyncRunning => 'Synchronisation avec Discogs…';

  @override
  String settingsAutoSyncLastRun(String time, int sent, int added) {
    return 'Dernière synchronisation $time : $sent envoyés, $added ajoutés.';
  }

  @override
  String settingsAutoSyncLastRunProblem(String time, String problem) {
    return 'Dernière synchronisation $time : $problem Nouvel essai plus tard.';
  }

  @override
  String get settingsAutoSyncProblemNoConnection => 'Pas de connexion.';

  @override
  String get settingsAutoSyncProblemDiscogsBusy => 'Discogs était surchargé.';

  @override
  String get settingsAutoSyncProblemFailed => 'Un problème est survenu.';

  @override
  String get settingsImportExport => 'Import & Export';

  @override
  String get settingsImportExportSubtitle =>
      'Déplacer des enregistrements vers et depuis Discogs ou des fichiers CSV';

  @override
  String get settingsFailedActions => 'Actions échouées';

  @override
  String get settingsFailedActionsSubtitle =>
      'Voir les actions en attente de réessai';

  @override
  String get settingsThumbnailCache => 'Cache des miniatures';

  @override
  String get settingsLocalData => 'Données locales';

  @override
  String get settingsClearCollection => 'Effacer la collection';

  @override
  String get settingsClearWishlist => 'Effacer la liste de souhaits';

  @override
  String get settingsTourRestart => 'Redémarrer la visite';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Paramètre système';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionClear => 'Effacer';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageGerman => 'Deutsch';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageDutch => 'Nederlands';

  @override
  String get actionSave => 'Enregistrer';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get actionClose => 'Fermer';

  @override
  String get searchSaveTooltip => 'Enregistrer la recherche';

  @override
  String get searchNameHint => 'Nom de la recherche';

  @override
  String searchSavedSnack(String name) {
    return 'Recherche « $name » enregistrée';
  }

  @override
  String get savedSearchesTooltip => 'Recherches enregistrées';

  @override
  String get searchErrorNoToken =>
      'Connectez un jeton Discogs dans Réglages pour rechercher.';

  @override
  String get searchErrorInvalidToken =>
      'Votre jeton Discogs n\'est pas valide. Reconnectez-vous dans Réglages.';

  @override
  String get searchErrorRateLimited =>
      'Trop de requêtes. Patientez un instant et réessayez.';

  @override
  String get searchErrorNetwork =>
      'Pas de connexion Internet. Votre collection et votre liste d\'envies restent disponibles hors ligne.';

  @override
  String get searchErrorStorage =>
      'Impossible de charger votre jeton enregistré. Réessayez.';

  @override
  String get searchErrorDiscogs => 'Impossible de joindre Discogs. Réessayez.';

  @override
  String retryInSeconds(int seconds) {
    return 'Réessayer dans $seconds s';
  }

  @override
  String get loadMoreFailed => 'Échec du chargement — touchez pour réessayer';

  @override
  String resultRange(int shown, int total) {
    return '1–$shown sur $total';
  }

  @override
  String get savedFiltersTooltip => 'Filtres enregistrés';

  @override
  String filtersActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filtres actifs',
      one: '1 filtre actif',
    );
    return '$_temp0';
  }

  @override
  String get collectionLoadFailed =>
      'Impossible de charger votre collection depuis l\'appareil.';

  @override
  String get wishlistLoadFailed =>
      'Impossible de charger votre liste d\'envies depuis l\'appareil.';

  @override
  String get collectionRefreshFailed =>
      'Impossible d\'actualiser votre collection. Veuillez réessayer.';

  @override
  String get wishlistRefreshFailed =>
      'Impossible d\'actualiser votre liste d\'envies. Veuillez réessayer.';

  @override
  String get collectionShakeEmpty =>
      'Votre collection est vide — ajoutez d\'abord des disques.';

  @override
  String get wishlistShakeEmpty =>
      'Votre liste d\'envies est vide — ajoutez d\'abord des disques.';

  @override
  String get settingsDuplicates => 'Doublons possibles';

  @override
  String get settingsDuplicatesSubtitle =>
      'Vérifiez les disques qui figurent peut-être deux fois dans vos listes';

  @override
  String get settingsSavedSearches => 'Recherches et filtres enregistrés';

  @override
  String get settingsSavedSearchesSubtitle =>
      'Gérez vos recherches et filtres enregistrés';

  @override
  String get settingsClearCollectionConfirmTitle => 'Effacer la collection ?';

  @override
  String get settingsClearWishlistConfirmTitle =>
      'Effacer la liste d\'envies ?';

  @override
  String settingsClearConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cela supprime définitivement les $count éléments de cet appareil. Votre compte Discogs n\'est pas modifié.',
      one:
          'Cela supprime définitivement 1 élément de cet appareil. Votre compte Discogs n\'est pas modifié.',
    );
    return '$_temp0';
  }

  @override
  String settingsClearedCollection(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments effacés de votre collection.',
      one: '1 élément effacé de votre collection.',
    );
    return '$_temp0';
  }

  @override
  String settingsClearedWishlist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments effacés de votre liste d\'envies.',
      one: '1 élément effacé de votre liste d\'envies.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearCollectionFailed =>
      'Impossible d\'effacer votre collection.';

  @override
  String get settingsClearWishlistFailed =>
      'Impossible d\'effacer votre liste d\'envies.';

  @override
  String get shortcutsTitle => 'Raccourcis clavier';

  @override
  String get shortcutSwitchTab => 'Changer d\'onglet';

  @override
  String get shortcutBack => 'Retour';

  @override
  String get shortcutBackKeys => '⌘[ ou Échap';

  @override
  String get shortcutReturnKey => 'Entrée';

  @override
  String get shortcutOpen => 'Ouvrir l\'élément sélectionné';

  @override
  String get shortcutShowList => 'Afficher les raccourcis clavier';

  @override
  String get noCoverImage => 'Pas de pochette';

  @override
  String get inYourCollection => 'Dans votre collection';

  @override
  String get onYourWishlist => 'Dans votre liste d\'envies';

  @override
  String get filterSaveTooltip => 'Enregistrer le filtre';

  @override
  String get filterNameHint => 'Nom du filtre';

  @override
  String filterSavedSnack(String name) {
    return 'Filtre « $name » enregistré';
  }

  @override
  String get filterCollectionTitle => 'Filtrer la collection';

  @override
  String get filterWishlistTitle => 'Filtrer la liste d\'envies';

  @override
  String get filterDecade => 'Décennie';

  @override
  String get filterFormat => 'Format';

  @override
  String get filterLabel => 'Label';

  @override
  String get filterGenre => 'Genre';

  @override
  String get filterStyle => 'Style';

  @override
  String get filterMediaCondition => 'État du disque';

  @override
  String get filterSleeveCondition => 'État de la pochette';

  @override
  String get filterTag => 'Tag';

  @override
  String get filterStorageLocation => 'Emplacement';

  @override
  String get filterSyncStatus => 'État de synchronisation';

  @override
  String get filterCoverImage => 'Pochette';

  @override
  String get filterHasCover => 'Avec pochette';

  @override
  String get filterNoCover => 'Sans pochette';

  @override
  String get filterTargetPrice => 'Prix cible';

  @override
  String get filterHasTargetPrice => 'Avec prix cible';

  @override
  String get filterNoTargetPrice => 'Sans prix cible';

  @override
  String get syncStatusLocalOnly => 'Enregistré sur cet appareil';

  @override
  String get syncStatusSynced => 'Synchronisé';

  @override
  String get syncStatusPending => 'En attente de synchronisation';

  @override
  String get syncStatusFailed => 'Échec de la synchronisation';

  @override
  String get syncStatusConflict => 'À vérifier';

  @override
  String get syncStatusOffline => 'Hors ligne';

  @override
  String get actionRemove => 'Supprimer';

  @override
  String get untitled => '(Sans titre)';

  @override
  String get detailStatus => 'État';

  @override
  String get detailCountry => 'Pays';

  @override
  String get detailReleased => 'Sortie';

  @override
  String get detailDiscogsId => 'ID Discogs';

  @override
  String get detailNotes => 'Notes';

  @override
  String get detailAdded => 'Ajouté';

  @override
  String get detailUpdated => 'Mis à jour';

  @override
  String get detailRefreshFailed =>
      'Échec de l\'actualisation. Veuillez réessayer.';

  @override
  String get detailNoInternet => 'Pas de connexion Internet.';

  @override
  String get detailNotesSaved => 'Notes enregistrées.';

  @override
  String get detailRemoveFailed =>
      'Impossible de supprimer l\'élément. Veuillez réessayer.';

  @override
  String get detailEditNotes => 'Modifier les notes';

  @override
  String get detailNotesSaveFailed =>
      'Impossible d\'enregistrer les notes. Veuillez réessayer.';

  @override
  String get detailNotFound => 'Élément introuvable.';

  @override
  String get detailNotFoundBody =>
      'Cet élément a peut-être été supprimé de votre appareil.';

  @override
  String get detailLoadFailed =>
      'Impossible de charger cet élément depuis l\'appareil.';

  @override
  String get detailAlsoRemoveWantlist =>
      'Supprimer aussi de ma wantlist Discogs';

  @override
  String get detailDiscogsNotAffected =>
      'Votre compte Discogs n\'est pas modifié.';

  @override
  String get detailRemoveWishlistBody =>
      'Cela supprime l\'élément de votre liste d\'envies Cratewise.';

  @override
  String get detailTagsSaved => 'Tags enregistrés.';

  @override
  String get detailRemoveCollectionTitle => 'Supprimer de Cratewise ?';

  @override
  String get detailRemoveCollectionBody =>
      'Cela supprime l\'élément de votre collection Cratewise.';

  @override
  String get detailAlsoRemoveDiscogsCollection =>
      'Supprimer aussi de ma collection Discogs';

  @override
  String get detailDiscogsCollectionNotAffected =>
      'Votre collection Discogs n\'est pas modifiée.';

  @override
  String get detailStorageSaved => 'Emplacement enregistré.';

  @override
  String get detailConditionsSaved => 'État enregistré.';

  @override
  String get detailCollectionItemTitle => 'Élément de la collection';

  @override
  String get detailEditConditions => 'Modifier l\'état';

  @override
  String get detailEditTags => 'Modifier les tags';

  @override
  String get detailEditStorage => 'Modifier l\'emplacement';

  @override
  String get detailRemoveFromCratewise => 'Supprimer de Cratewise';

  @override
  String get detailConditionsSaveFailed =>
      'Impossible d\'enregistrer l\'état. Veuillez réessayer.';

  @override
  String get detailStorageSaveFailed =>
      'Impossible d\'enregistrer l\'emplacement. Veuillez réessayer.';

  @override
  String get detailAddTagHint => 'Ajouter un tag';

  @override
  String get detailAddTag => 'Ajouter le tag';

  @override
  String get detailTagsSaveFailed =>
      'Impossible d\'enregistrer les tags. Veuillez réessayer.';

  @override
  String get detailPersonalNotes => 'Notes personnelles';

  @override
  String get detailMedia => 'Disque';

  @override
  String get detailSleeve => 'Pochette';

  @override
  String get detailLocation => 'Emplacement';

  @override
  String get detailTags => 'Tags';

  @override
  String get detailTargetPriceSaved => 'Prix cible enregistré.';

  @override
  String get detailRemoveWishlistTitle => 'Retirer de la liste d\'envies ?';

  @override
  String get detailWishlistItemTitle => 'Élément de la liste d\'envies';

  @override
  String get detailAddToCollection => 'Ajouter à la collection';

  @override
  String get detailEditTargetPrice => 'Modifier le prix cible';

  @override
  String get detailRemoveFromWishlist => 'Retirer de la liste d\'envies';

  @override
  String get detailInvalidPrice =>
      'Saisissez un prix valide ou laissez vide pour effacer.';

  @override
  String get detailLeaveEmptyToClear => 'Laisser vide pour effacer';

  @override
  String get detailTargetPriceSaveFailed =>
      'Impossible d\'enregistrer le prix cible. Veuillez réessayer.';

  @override
  String get detailNotSet => 'Non défini';

  @override
  String get detailAddedToCollection => 'Ajouté à votre collection';

  @override
  String get detailAlreadyInCollection => 'Déjà dans votre collection';

  @override
  String get detailCollectionQueued =>
      'Échec de l\'ajout à la collection — nouvelle tentative prévue.';

  @override
  String get detailAddedToWishlist => 'Ajouté à votre liste d\'envies';

  @override
  String get detailAlreadyInWishlist => 'Déjà dans votre liste d\'envies';

  @override
  String get detailWishlistQueued =>
      'Échec de l\'ajout à la liste d\'envies — nouvelle tentative prévue.';

  @override
  String get detailRemoveCollectionFailed =>
      'Impossible de retirer de la collection. Veuillez réessayer.';

  @override
  String get detailRemoveFromCollectionTitle => 'Retirer de la collection ?';

  @override
  String get detailRemovedFromCollection => 'Retiré de votre collection';

  @override
  String get detailRemoveWishlistFailed =>
      'Impossible de retirer de la liste d\'envies. Veuillez réessayer.';

  @override
  String get detailRemovedFromWishlist => 'Retiré de votre liste d\'envies';

  @override
  String get detailReleaseTitle => 'Détails de la sortie';

  @override
  String get detailRemoveFromCollection => 'Retirer de la collection';

  @override
  String get detailAdding => 'Ajout…';

  @override
  String get detailInCollection => 'Dans la collection';

  @override
  String get detailAddToWishlist => 'Ajouter à la liste d\'envies';

  @override
  String get detailInWishlist => 'Dans la liste d\'envies';

  @override
  String get detailTracklist => 'Liste des titres';

  @override
  String get detailIdentifiers => 'Identifiants';

  @override
  String get detailReleaseNotes => 'Notes de la sortie';

  @override
  String get detailErrorNoToken =>
      'Connectez un jeton Discogs dans Réglages pour voir les détails.';

  @override
  String get detailErrorNetwork =>
      'Pas de connexion Internet. Ouvrez cette sortie en ligne pour pouvoir la consulter hors ligne.';

  @override
  String detailCachedBanner(String date) {
    return 'Données enregistrées · mises à jour le $date';
  }

  @override
  String detailShowReleasesOf(String label) {
    return 'Afficher les sorties de $label';
  }

  @override
  String imageXofY(int index, int count) {
    return 'Image $index sur $count';
  }

  @override
  String get statsLoadFailed => 'Impossible de charger les statistiques.';

  @override
  String get statsByDecade => 'Par décennie';

  @override
  String get statsByFormat => 'Par format';

  @override
  String get statsByGenre => 'Par genre';

  @override
  String get statsByStyle => 'Par style';

  @override
  String get statsOverview => 'Aperçu';

  @override
  String get statsRecords => 'Disques';

  @override
  String get statsArtists => 'Artistes';

  @override
  String get statsLabels => 'Labels';

  @override
  String get statsNoYear => 'Sans année';

  @override
  String get ieImportCollectionDiscogs =>
      'Importer la collection depuis Discogs';

  @override
  String get ieImportWishlistDiscogs =>
      'Importer la liste d\'envies depuis Discogs';

  @override
  String get ieExportCollectionDiscogs => 'Exporter la collection vers Discogs';

  @override
  String get ieExportWishlistDiscogs =>
      'Exporter la liste d\'envies vers Discogs';

  @override
  String get ieExportCollectionCsv => 'Exporter la collection en CSV';

  @override
  String get ieExportWishlistCsv => 'Exporter la liste d\'envies en CSV';

  @override
  String get ieImportCollectionCsv => 'Importer la collection depuis un CSV';

  @override
  String get ieImportWishlistCsv => 'Importer la liste d\'envies depuis un CSV';

  @override
  String get ieViewHistory => 'Voir l\'historique des imports et exports';

  @override
  String get ieRemovalsToSync => 'Suppressions à synchroniser avec Discogs';

  @override
  String get ieCsvFiles => 'Fichiers CSV';

  @override
  String get ieHistory => 'Historique';

  @override
  String get syncReviewTitle => 'Vérifier les changements de synchronisation';

  @override
  String get nounCollection => 'collection';

  @override
  String get nounWishlist => 'liste d\'envies';

  @override
  String csvChooseFileBody(String noun) {
    return 'Choisissez un fichier CSV exporté de Cratewise ou Discogs pour prévisualiser l\'import de votre $noun.';
  }

  @override
  String csvRowError(int row, String message) {
    return 'Ligne $row : $message';
  }

  @override
  String andMore(int count) {
    return '…et $count de plus';
  }

  @override
  String get nothingToImport => 'Rien à importer';

  @override
  String importRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importer $count disques',
      one: 'Importer 1 disque',
    );
    return '$_temp0';
  }

  @override
  String savingYour(String noun) {
    return 'Enregistrement de votre $noun…';
  }

  @override
  String addedTo(String noun) {
    return 'Ajouté à la $noun';
  }

  @override
  String get importFailed => 'Échec de l\'import';

  @override
  String get csvSelectFile => 'Sélectionnez un fichier CSV';

  @override
  String get csvChooseFile => 'Choisir un fichier';

  @override
  String get importPreview => 'Aperçu de l\'import';

  @override
  String get csvFile => 'Fichier';

  @override
  String get csvTotalRows => 'Lignes au total';

  @override
  String get readyToImport => 'Prêt à importer';

  @override
  String get csvSkippedDuplicate => 'Ignoré (doublon)';

  @override
  String get csvErrors => 'Erreurs';

  @override
  String get csvValidationErrors => 'Erreurs de validation';

  @override
  String get csvChooseDifferentFile => 'Choisir un autre fichier';

  @override
  String get importComplete => 'Import terminé';

  @override
  String get countSkipped => 'Ignorés';

  @override
  String get countFailed => 'Échecs';

  @override
  String get actionDone => 'Terminé';

  @override
  String get csvCouldNotRead => 'Impossible de lire ce fichier';

  @override
  String get csvReadFailed =>
      'Une erreur est survenue lors de la lecture du fichier.';

  @override
  String get actionTryAgain => 'Réessayer';

  @override
  String get importFromDiscogs => 'Importer depuis Discogs';

  @override
  String get collectionPreview => 'Aperçu de la collection';

  @override
  String get wishlistPreview => 'Aperçu de la liste d\'envies';

  @override
  String get importRateLimited =>
      'Discogs a limité les requêtes et toutes les tentatives ont échoué. Patientez une minute et réessayez.';

  @override
  String get importNoInternet =>
      'Pas de connexion Internet. Vérifiez votre connexion et réessayez.';

  @override
  String get somethingWentWrongConnection =>
      'Une erreur est survenue. Vérifiez votre connexion et réessayez.';

  @override
  String discogsListEmpty(String list) {
    return 'Votre $list Discogs semble vide.';
  }

  @override
  String importWillLink(int count, String noun) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count éléments sont déjà dans votre $noun et seront liés à Discogs.',
      one: '1 élément est déjà dans votre $noun et sera lié à Discogs.',
    );
    return '$_temp0';
  }

  @override
  String importInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count éléments ne peuvent pas être importés (informations manquantes).',
      one: '1 élément ne peut pas être importé (informations manquantes).',
    );
    return '$_temp0';
  }

  @override
  String importPendingRemoval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count éléments ont été supprimés localement et attendent leur suppression sur Discogs ; ils ne seront pas réimportés.',
      one:
          '1 élément a été supprimé localement et attend sa suppression sur Discogs ; il ne sera pas réimporté.',
    );
    return '$_temp0';
  }

  @override
  String importAndLink(String records, String links) {
    return 'Importer $records + lier $links';
  }

  @override
  String linkExisting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lier $count éléments existants',
      one: 'Lier 1 élément existant',
    );
    return '$_temp0';
  }

  @override
  String importingItem(int current, int total) {
    return 'Import de l\'élément $current sur $total…';
  }

  @override
  String connectToImport(String noun) {
    return 'Connectez votre compte Discogs dans Réglages pour importer votre $noun.';
  }

  @override
  String exportAlreadyLinked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count éléments sont déjà liés à votre collection Discogs et seront ignorés.',
      one: '1 élément est déjà lié à votre collection Discogs et sera ignoré.',
    );
    return '$_temp0';
  }

  @override
  String exportAlreadyInWantlist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count éléments sont déjà dans votre wantlist Discogs et seront ignorés.',
      one: '1 élément est déjà dans votre wantlist Discogs et sera ignoré.',
    );
    return '$_temp0';
  }

  @override
  String exportInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count éléments ne peuvent pas être exportés (ID de sortie Discogs manquant).',
      one:
          '1 élément ne peut pas être exporté (ID de sortie Discogs manquant).',
    );
    return '$_temp0';
  }

  @override
  String get nothingToExport => 'Rien à exporter';

  @override
  String exportRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Exporter $count disques',
      one: 'Exporter 1 disque',
    );
    return '$_temp0';
  }

  @override
  String exportingItem(int current, int total) {
    return 'Export de l\'élément $current sur $total…';
  }

  @override
  String exportingYour(String noun) {
    return 'Export de votre $noun…';
  }

  @override
  String connectToExport(String noun) {
    return 'Connectez votre compte Discogs dans Réglages pour exporter votre $noun.';
  }

  @override
  String get importTotalFound => 'Total trouvé';

  @override
  String get importNewItems => 'Nouveaux éléments';

  @override
  String get importAlreadyLinked => 'Déjà liés';

  @override
  String get importCannotImport => 'Import impossible';

  @override
  String get importPendingRemovalLabel => 'Suppression en attente';

  @override
  String get importLinkedToDiscogs => 'Liés à Discogs';

  @override
  String get noDiscogsAccount => 'Aucun compte Discogs connecté';

  @override
  String get exportPreview => 'Aperçu de l\'export';

  @override
  String get exportTotalLocal => 'Total des éléments locaux';

  @override
  String get readyToExport => 'Prêt à exporter';

  @override
  String get exportAlreadyLinkedLabel => 'Déjà liés à Discogs';

  @override
  String get exportCannotExport => 'Export impossible';

  @override
  String get exportComplete => 'Export terminé';

  @override
  String get exportAddedToDiscogs => 'Ajoutés à Discogs';

  @override
  String get exportNotAvailable => 'Export indisponible';

  @override
  String recordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count disques',
      one: '1 disque',
    );
    return '$_temp0';
  }

  @override
  String existingItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments existants',
      one: '1 élément existant',
    );
    return '$_temp0';
  }

  @override
  String get csvExportCollectionEmpty =>
      'Votre collection est vide. Ajoutez d\'abord des éléments.';

  @override
  String get csvExportWishlistEmpty =>
      'Votre liste d\'envies est vide. Ajoutez d\'abord des éléments.';

  @override
  String get exportFailed => 'Échec de l\'export';

  @override
  String csvSampleRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aperçu ($count premières lignes)',
      one: 'Aperçu (première ligne)',
    );
    return '$_temp0';
  }

  @override
  String exportRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Exporter $count lignes',
      one: 'Exporter 1 ligne',
    );
    return '$_temp0';
  }

  @override
  String rowsExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes exportées',
      one: '1 ligne exportée',
    );
    return '$_temp0';
  }

  @override
  String get csvFileGone =>
      'Fichier indisponible. Veuillez exporter à nouveau.';

  @override
  String get csvRowsToExport => 'Lignes à exporter';

  @override
  String get csvColumns => 'Colonnes';

  @override
  String get csvNoData => 'Aucune donnée à afficher';

  @override
  String get csvEmptyRow => '(ligne vide)';

  @override
  String get csvGenerating => 'Génération du CSV…';

  @override
  String get csvShareAgain => 'Partager à nouveau';

  @override
  String historyShowing(int shown, int total) {
    return '$shown tâches sur $total';
  }

  @override
  String get historyEntryDeleted => 'Entrée supprimée';

  @override
  String get actionUndo => 'Annuler';

  @override
  String get historyTitle => 'Historique des imports et exports';

  @override
  String get historyLoadMore => 'Charger plus';

  @override
  String get historyRoute => 'Trajet';

  @override
  String get historyStarted => 'Démarré';

  @override
  String get historyEmpty => 'Aucun historique';

  @override
  String get historyEmptyBody => 'Les imports et exports apparaîtront ici.';

  @override
  String get historyLoadFailed =>
      'Impossible de charger l\'historique depuis l\'appareil.';

  @override
  String get jobCompleted => 'Terminé';

  @override
  String get jobCompletedWithErrors => 'Terminé avec des erreurs';

  @override
  String get jobRunning => 'En cours';

  @override
  String get jobIdle => 'Inactif';

  @override
  String get jobValidating => 'Validation';

  @override
  String get jobPreviewing => 'Aperçu';

  @override
  String get jobCancelled => 'Annulé';

  @override
  String get jobAutoSync => 'Synchronisation automatique avec Discogs';

  @override
  String get jobTwoWaySync => 'Synchronisation bidirectionnelle avec Discogs';

  @override
  String get jobSent => 'Envoyés';

  @override
  String get jobExported => 'Exportés';

  @override
  String get failedClearAllTitle => 'Effacer toutes les actions échouées ?';

  @override
  String get failedClearAllBody =>
      'Toutes les actions échouées seront supprimées définitivement. Cette action est irréversible.';

  @override
  String retryingXofY(int current, int total) {
    return 'Nouvelle tentative $current sur $total…';
  }

  @override
  String get failedRetryAll => 'Tout réessayer';

  @override
  String get failedTypeRefresh => 'Actualiser les infos de la sortie';

  @override
  String get failedTypeCacheCover => 'Mettre la pochette en cache';

  @override
  String get failedTypeUpdateCollection =>
      'Mettre à jour l\'élément de collection';

  @override
  String get failedTypeRemoveCollection => 'Retirer de la collection';

  @override
  String get failedTypeAddWishlist => 'Ajouter à la liste d\'envies';

  @override
  String get failedTypeUpdateWishlist =>
      'Mettre à jour l\'élément de la liste d\'envies';

  @override
  String get failedQueued => 'En file d\'attente';

  @override
  String get failedAbandoned => 'Abandonné';

  @override
  String get failedMsgRefreshed => 'Infos de la sortie mises à jour.';

  @override
  String get failedMsgNoToken =>
      'Connectez votre compte Discogs pour réessayer.';

  @override
  String get failedMsgRateLimited => 'Trop de requêtes — réessayez bientôt.';

  @override
  String get failedMsgNetwork => 'Réseau indisponible — réessayez plus tard.';

  @override
  String get failedMsgRefreshFailed =>
      'Échec de l\'actualisation — réessayez plus tard.';

  @override
  String get failedMsgCoverCached => 'Pochette mise en cache.';

  @override
  String get failedMsgNoCover =>
      'Aucune pochette disponible pour cette sortie.';

  @override
  String get failedMsgCoverFailed =>
      'Échec de la mise en cache de la pochette — réessayez plus tard.';

  @override
  String get failedMsgAddedCollection => 'Élément ajouté à la collection.';

  @override
  String get failedMsgAlreadyCollection => 'Déjà dans votre collection.';

  @override
  String get failedMsgInvalid =>
      'Échec — les données de l\'élément sont invalides.';

  @override
  String get failedMsgCollectionSaveFailed =>
      'Impossible d\'enregistrer dans la collection — réessayez plus tard.';

  @override
  String get failedMsgAddedWishlist => 'Élément ajouté à la liste d\'envies.';

  @override
  String get failedMsgAlreadyWishlist => 'Déjà dans votre liste d\'envies.';

  @override
  String get failedMsgWishlistSaveFailed =>
      'Impossible d\'enregistrer dans la liste d\'envies — réessayez plus tard.';

  @override
  String get failedMsgNoRetry =>
      'Aucune nouvelle tentative possible pour ce type d\'action.';

  @override
  String get failedAttempts => 'Tentatives';

  @override
  String get failedLastTried => 'Dernier essai';

  @override
  String get failedEmpty => 'Aucune action échouée';

  @override
  String get failedEmptyBody => 'Tout est à jour.';

  @override
  String get failedLoadFailed =>
      'Impossible de charger les actions échouées depuis l\'appareil.';

  @override
  String get pendingIntroCollection =>
      'Ces disques ont été supprimés localement et seront retirés de votre collection Discogs après confirmation.';

  @override
  String get pendingIntroWantlist =>
      'Ces disques ont été supprimés localement et seront retirés de votre wantlist Discogs après confirmation.';

  @override
  String get pendingIntroBoth =>
      'Ces disques ont été supprimés localement et seront retirés de votre collection et wantlist Discogs après confirmation.';

  @override
  String pendingRemoveN(int count) {
    return 'Retirer $count de Discogs';
  }

  @override
  String removingItem(int current, int total) {
    return 'Suppression de l\'élément $current sur $total…';
  }

  @override
  String get removingFromDiscogs => 'Suppression de Discogs…';

  @override
  String removedFromDiscogsCount(int count) {
    return 'Retirés de Discogs : $count';
  }

  @override
  String couldNotRemoveCount(int count) {
    return 'Non retirés : $count';
  }

  @override
  String get pendingEmptyBody =>
      'Les disques que vous supprimez et choisissez de retirer aussi de Discogs apparaîtront ici.';

  @override
  String get pendingTitle => 'Suppressions à synchroniser';

  @override
  String get pendingComplete => 'Suppressions terminées';

  @override
  String get pendingEmpty => 'Rien à supprimer';

  @override
  String get pendingNoToken =>
      'Connectez votre compte Discogs dans Réglages pour synchroniser les suppressions.';

  @override
  String get pendingLoadFailed =>
      'Impossible de charger les suppressions en attente.';

  @override
  String get syncNoToken =>
      'Liez votre compte Discogs dans Réglages pour synchroniser.';

  @override
  String syncDone(int count) {
    return '$count synchronisé(s).';
  }

  @override
  String syncFailedCount(int count) {
    return '$count en échec.';
  }

  @override
  String get syncStoppedEarly => 'Arrêt anticipé ; réessayez pour terminer.';

  @override
  String syncingXofY(int current, int total) {
    return 'Synchronisation $current sur $total…';
  }

  @override
  String syncNChanges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Synchroniser $count changements',
      one: 'Synchroniser 1 changement',
    );
    return '$_temp0';
  }

  @override
  String get syncRateLimited =>
      'Discogs est occupé. Réessayez dans quelques minutes.';

  @override
  String get syncLoadFailed =>
      'Impossible de charger vos listes Discogs. Réessayez plus tard.';

  @override
  String get syncAllInSync => 'Tout est synchronisé.';

  @override
  String get syncKindLocalNew => 'nouveaux ici';

  @override
  String get syncKindRemoteNew => 'nouveaux sur Discogs';

  @override
  String get syncKindLocalChanged => 'modifiés ici';

  @override
  String get syncKindRemoteChanged => 'modifiés sur Discogs';

  @override
  String get syncKindPendingDeletion => 'en attente de suppression sur Discogs';

  @override
  String get syncKindDuplicate => 'à lier';

  @override
  String get syncKindConflict => 'en conflit';

  @override
  String get syncKindUnsupported => 'non pris en charge';

  @override
  String get syncDescLocalNew =>
      'Uniquement dans Cratewise. Sera ajouté à Discogs.';

  @override
  String get syncDescRemoteNew => 'Uniquement sur Discogs. Sera ajouté ici.';

  @override
  String get syncDescLocalChanged => 'Modifié ici. Sera envoyé à Discogs.';

  @override
  String get syncDescRemoteChanged =>
      'Modifié sur Discogs. Sera mis à jour ici.';

  @override
  String get syncDescPendingDeletion =>
      'Vous l\'avez supprimé ici. Le retirer aussi de Discogs ?';

  @override
  String get syncDescDuplicateChoice =>
      'Aussi sur Discogs, avec d\'autres détails. Quelle version est la bonne ?';

  @override
  String get syncDescDuplicate => 'Aussi sur Discogs. Sera lié.';

  @override
  String get syncDescBothChanged => 'Modifié ici et sur Discogs.';

  @override
  String get syncDescRemovedOnDiscogs => 'N\'est plus sur Discogs.';

  @override
  String get syncDescDifferent => 'Différent ici et sur Discogs.';

  @override
  String get syncDescUnsupported =>
      'Discogs a une valeur que Cratewise ne peut pas stocker. Ignoré.';

  @override
  String syncHere(String details) {
    return 'Ici : $details';
  }

  @override
  String syncDiscogsSide(String details) {
    return 'Discogs : $details';
  }

  @override
  String get syncKeepMine => 'Garder la mienne';

  @override
  String get syncUseDiscogs => 'Utiliser Discogs';

  @override
  String get syncSkip => 'Ignorer';

  @override
  String get syncEmpty => '(vide)';

  @override
  String get syncOffline =>
      'Vous êtes hors ligne. La synchronisation avec Discogs nécessite une connexion ; rien n\'a été modifié.';

  @override
  String get syncLastKnown => 'Dernier état local connu';

  @override
  String syncUnsentCollection(int count) {
    return 'Éléments de collection pas encore sur Discogs : $count';
  }

  @override
  String syncUnsentWishlist(int count) {
    return 'Éléments de la liste d\'envies pas encore sur Discogs : $count';
  }

  @override
  String syncRemovalsWaiting(int count) {
    return 'Suppressions en attente pour Discogs : $count';
  }

  @override
  String dupRelease(int id) {
    return 'Sortie $id';
  }

  @override
  String get dupSameRelease => 'Même sortie Discogs';

  @override
  String get dupSameArtistTitleYear => 'Même artiste, titre et année';

  @override
  String get dupLoadFailed => 'Impossible de rechercher les doublons.';

  @override
  String get dupNone => 'Aucun doublon possible trouvé.';

  @override
  String get dupSaveFailed => 'Échec de l\'enregistrement. Veuillez réessayer.';

  @override
  String get dupKeepMultiple => 'Garder comme plusieurs exemplaires';

  @override
  String savedDeleted(String name) {
    return '« $name » supprimé';
  }

  @override
  String savedSubtitle(String type, String date) {
    return '$type · dernière utilisation $date';
  }

  @override
  String get savedRename => 'Renommer';

  @override
  String get savedDelete => 'Supprimer';

  @override
  String get savedNameHint => 'Nom';

  @override
  String get savedNoSearches => 'Aucune recherche enregistrée';

  @override
  String get savedNoFilters => 'Aucun filtre enregistré';

  @override
  String get savedSearchesHint =>
      'Touchez l\'icône signet pendant une recherche pour l\'enregistrer.';

  @override
  String get savedFiltersHint =>
      'Touchez l\'icône signet dans le panneau de filtres pour enregistrer un filtre.';

  @override
  String get savedTypeSearch => 'Recherche Discogs';

  @override
  String get savedTypeCollectionFilter => 'Filtre de collection';

  @override
  String get savedTypeWishlistFilter => 'Filtre de liste d\'envies';

  @override
  String get onboardingWelcomeTitle => 'Bienvenue dans Cratewise';

  @override
  String get onboardingConnectTitle => 'Connecter Discogs';

  @override
  String get onboardingImportTitle => 'Importer la collection';

  @override
  String get onboardingWelcomeHeadline =>
      'Votre collection de disques, toujours à portée de main.';

  @override
  String get onboardingWelcomeBody =>
      'Cratewise enregistre votre collection et votre liste d\'envies Discogs sur l\'appareil, pour retrouver vite ce que vous avez, partout. Ensuite, vous connectez votre compte Discogs et importez vos données.';

  @override
  String get onboardingStart => 'Commencer';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingImportBody =>
      'Importez votre collection et votre liste d\'envies depuis Discogs. Tous vos disques sont récupérés et enregistrés sur l\'appareil.';

  @override
  String get onboardingGoToImport => 'Aller à Import et export';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get aboutTitle => 'À propos de Cratewise';

  @override
  String get aboutLoading => 'Chargement…';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutLegalese =>
      'Logiciel libre sous GNU GPL v3.0. Utilise l\'API Discogs. Non affilié à Discogs.';

  @override
  String get feedbackTitle => 'Envoyer un avis';

  @override
  String get feedbackSubtitle =>
      'Signalez un problème ou partagez une idée par e-mail';

  @override
  String feedbackNoMailApp(String address) {
    return 'Impossible d\'ouvrir une app de messagerie. Écrivez à $address.';
  }

  @override
  String get tokenBrowserFailed =>
      'Impossible d\'ouvrir le navigateur. Allez sur discogs.com/settings/developers.';

  @override
  String get tokenInvalid => 'Jeton non reconnu. Vérifiez-le et réessayez.';

  @override
  String get tokenNoInternet =>
      'Pas de connexion Internet. Vérifiez votre réseau et réessayez.';

  @override
  String get tokenSaveFailed => 'Jeton validé mais non enregistré. Réessayez.';

  @override
  String get tokenDiscogsUnreachable =>
      'Impossible de joindre Discogs. Réessayez plus tard.';

  @override
  String get tokenRemoveFailed =>
      'Impossible de supprimer le jeton. Réessayez.';

  @override
  String get tokenIntro =>
      'Connectez votre compte Discogs avec un jeton d\'accès personnel.';

  @override
  String tokenConnectedAs(String username) {
    return 'Connecté en tant que @$username';
  }

  @override
  String get tokenDisconnect => 'Déconnecter';

  @override
  String get tokenLabel => 'Jeton d\'accès personnel';

  @override
  String get tokenHint => 'Collez votre jeton ici';

  @override
  String get tokenHelper => 'Les jetons Discogs font 40 caractères';

  @override
  String get tokenShow => 'Afficher le jeton';

  @override
  String get tokenHide => 'Masquer le jeton';

  @override
  String get tokenValidate => 'Valider le jeton';

  @override
  String get tokenRemove => 'Supprimer le jeton';

  @override
  String get tokenValidating => 'Validation…';

  @override
  String get tokenFindAt => 'Votre jeton se trouve sur ';
}
