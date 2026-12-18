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
}
