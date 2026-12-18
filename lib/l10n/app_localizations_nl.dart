// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get navSearch => 'Zoeken';

  @override
  String get navCollection => 'Collectie';

  @override
  String get navWishlist => 'Verlanglijst';

  @override
  String get navStatistics => 'Statistieken';

  @override
  String get navSettings => 'Instellingen';

  @override
  String get searchHint => 'Artiest, album of label…';

  @override
  String get searchClearTooltip => 'Zoekopdracht wissen';

  @override
  String get searchEmptyTitle => 'Zoek op Discogs';

  @override
  String get searchEmptyBody =>
      'Typ een artiest-, album- of labelnaam om te zoeken.';

  @override
  String get searchNoResultsTitle => 'Geen resultaten';

  @override
  String get searchNoResultsBody => 'Probeer een andere zoekterm.';

  @override
  String get searchSelectResultTitle => 'Selecteer een resultaat';

  @override
  String get searchSelectResultBody =>
      'Tik op een zoekresultaat om de details te bekijken.';

  @override
  String get searchFilterRelease => 'Release';

  @override
  String get searchFilterArtist => 'Artiest';

  @override
  String get searchFilterLabel => 'Label';

  @override
  String get filterButtonTooltip => 'Filter';

  @override
  String get searchFilterSheetTitle => 'Zoekfilters';

  @override
  String get searchScopeTitle => 'Zoeken in';

  @override
  String get sortTitle => 'Sorteren';

  @override
  String get filtersClearAll => 'Alles wissen';

  @override
  String get filtersApply => 'Toepassen';

  @override
  String get searchSortRelevance => 'Relevantie';

  @override
  String get sortNewestFirst => 'Nieuwste eerst';

  @override
  String get sortOldestFirst => 'Oudste eerst';

  @override
  String get searchVinylOnly => 'Alleen vinyl';

  @override
  String get searchNoResultsVinylOnlyBody =>
      'Geen vinylreleases gevonden voor deze zoekopdracht.';

  @override
  String get searchShowAllFormats => 'Alle formaten tonen';

  @override
  String get cachedResultsBanner => 'Opgeslagen resultaten worden weergegeven';

  @override
  String get collectionSearchHint => 'Doorzoek je collectie…';

  @override
  String get collectionEmptyTitle => 'Je collectie is leeg';

  @override
  String get collectionOfflineNote =>
      'Je collectie wordt op dit apparaat opgeslagen en werkt zonder internet.';

  @override
  String collectionNoResultsTitle(String query) {
    return 'Geen resultaten voor «$query»';
  }

  @override
  String get collectionNoResultsBody => 'Probeer een andere artiest of titel.';

  @override
  String get wishlistSearchHint => 'Doorzoek je verlanglijst…';

  @override
  String get wishlistEmptyTitle => 'Je verlanglijst is leeg';

  @override
  String get wishlistOfflineNote =>
      'Je verlanglijst wordt op dit apparaat opgeslagen en werkt zonder internet.';

  @override
  String wishlistNoResultsTitle(String query) {
    return 'Geen resultaten voor «$query»';
  }

  @override
  String get wishlistNoResultsBody => 'Probeer een andere artiest of titel.';

  @override
  String get addViaSearchHint =>
      'Gebruik het zoektabblad om releases te vinden en toe te voegen.';

  @override
  String get calculating => 'Berekenen…';

  @override
  String get settingsAutoSync => 'Automatisch synchroniseren met Discogs';

  @override
  String get settingsAutoSyncSubtitle =>
      'Platen die je aan je collectie of verlanglijst toevoegt, gaan direct naar je Discogs-account.';

  @override
  String get settingsAutoSyncNeedsAccount =>
      'Koppel hierboven je Discogs-account om dit te gebruiken.';

  @override
  String get settingsAutoSyncTurnedOff =>
      'Uitgezet omdat Discogs je token weigerde. Koppel opnieuw en zet het daarna weer aan.';

  @override
  String settingsAutoSyncConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count platen naar Discogs sturen?',
      one: '1 plaat naar Discogs sturen?',
    );
    return '$_temp0';
  }

  @override
  String get settingsAutoSyncConfirmBody =>
      'Platen in je collectie of verlanglijst die nog niet op Discogs staan, worden aan je Discogs-account toegevoegd. Platen die er al staan worden niet dubbel toegevoegd.';

  @override
  String get settingsAutoSyncConfirmAction => 'Aanzetten';

  @override
  String get settingsAutoSyncRunning => 'Bezig met synchroniseren met Discogs…';

  @override
  String settingsAutoSyncLastRun(String time, int sent, int added) {
    return 'Laatst gesynchroniseerd $time: $sent verstuurd, $added toegevoegd.';
  }

  @override
  String settingsAutoSyncLastRunProblem(String time, String problem) {
    return 'Laatste synchronisatie $time: $problem Er wordt opnieuw geprobeerd.';
  }

  @override
  String get settingsAutoSyncProblemNoConnection => 'Geen verbinding.';

  @override
  String get settingsAutoSyncProblemDiscogsBusy => 'Discogs had het te druk.';

  @override
  String get settingsAutoSyncProblemFailed => 'Er ging iets mis.';

  @override
  String get settingsImportExport => 'Importeren en exporteren';

  @override
  String get settingsImportExportSubtitle =>
      'Records verplaatsen naar en van Discogs of CSV-bestanden';

  @override
  String get settingsFailedActions => 'Mislukte acties';

  @override
  String get settingsFailedActionsSubtitle =>
      'Bekijk acties die wachten op een nieuwe poging';

  @override
  String get settingsThumbnailCache => 'Thumbnail-cache';

  @override
  String get settingsLocalData => 'Lokale gegevens';

  @override
  String get settingsClearCollection => 'Collectie wissen';

  @override
  String get settingsClearWishlist => 'Verlanglijst wissen';

  @override
  String get settingsTourRestart => 'Rondleiding opnieuw starten';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String get settingsLanguageSystem => 'Systeeminstelling';

  @override
  String get actionCancel => 'Annuleren';

  @override
  String get actionClear => 'Wissen';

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
  String get actionSave => 'Opslaan';

  @override
  String get actionRetry => 'Opnieuw';

  @override
  String get actionClose => 'Sluiten';

  @override
  String get searchSaveTooltip => 'Zoekopdracht opslaan';

  @override
  String get searchNameHint => 'Naam van de zoekopdracht';

  @override
  String searchSavedSnack(String name) {
    return 'Zoekopdracht \"$name\" opgeslagen';
  }

  @override
  String get savedSearchesTooltip => 'Opgeslagen zoekopdrachten';

  @override
  String get searchErrorNoToken =>
      'Koppel een Discogs-token in Instellingen om te zoeken.';

  @override
  String get searchErrorInvalidToken =>
      'Je Discogs-token is niet geldig. Koppel opnieuw via Instellingen.';

  @override
  String get searchErrorRateLimited =>
      'Te veel verzoeken. Wacht even en probeer het opnieuw.';

  @override
  String get searchErrorNetwork =>
      'Geen internetverbinding. Je collectie en verlanglijst zijn offline nog beschikbaar.';

  @override
  String get searchErrorStorage =>
      'Kon je opgeslagen token niet laden. Probeer het opnieuw.';

  @override
  String get searchErrorDiscogs =>
      'Kon Discogs niet bereiken. Probeer het opnieuw.';

  @override
  String retryInSeconds(int seconds) {
    return 'Opnieuw over $seconds s';
  }

  @override
  String get loadMoreFailed =>
      'Meer laden mislukt — tik om opnieuw te proberen';

  @override
  String resultRange(int shown, int total) {
    return '1–$shown van $total';
  }

  @override
  String get savedFiltersTooltip => 'Opgeslagen filters';

  @override
  String filtersActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filters actief',
      one: '1 filter actief',
    );
    return '$_temp0';
  }

  @override
  String get collectionLoadFailed =>
      'Kon je collectie niet van dit apparaat laden.';

  @override
  String get wishlistLoadFailed =>
      'Kon je verlanglijst niet van dit apparaat laden.';

  @override
  String get collectionRefreshFailed =>
      'Kon je collectie niet verversen. Probeer het opnieuw.';

  @override
  String get wishlistRefreshFailed =>
      'Kon je verlanglijst niet verversen. Probeer het opnieuw.';

  @override
  String get collectionShakeEmpty =>
      'Je collectie is leeg — voeg eerst platen toe.';

  @override
  String get wishlistShakeEmpty =>
      'Je verlanglijst is leeg — voeg eerst platen toe.';

  @override
  String get settingsDuplicates => 'Mogelijke dubbele platen';

  @override
  String get settingsDuplicatesSubtitle =>
      'Bekijk platen die mogelijk twee keer in je lijsten staan';

  @override
  String get settingsSavedSearches => 'Opgeslagen zoekopdrachten en filters';

  @override
  String get settingsSavedSearchesSubtitle =>
      'Beheer je opgeslagen zoekopdrachten en filters';

  @override
  String get settingsClearCollectionConfirmTitle => 'Collectie wissen?';

  @override
  String get settingsClearWishlistConfirmTitle => 'Verlanglijst wissen?';

  @override
  String settingsClearConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Dit verwijdert alle $count items definitief van dit apparaat. Je Discogs-account blijft ongewijzigd.',
      one:
          'Dit verwijdert 1 item definitief van dit apparaat. Je Discogs-account blijft ongewijzigd.',
    );
    return '$_temp0';
  }

  @override
  String settingsClearedCollection(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items uit je collectie gewist.',
      one: '1 item uit je collectie gewist.',
    );
    return '$_temp0';
  }

  @override
  String settingsClearedWishlist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items uit je verlanglijst gewist.',
      one: '1 item uit je verlanglijst gewist.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearCollectionFailed => 'Kon je collectie niet wissen.';

  @override
  String get settingsClearWishlistFailed => 'Kon je verlanglijst niet wissen.';

  @override
  String get shortcutsTitle => 'Sneltoetsen';

  @override
  String get shortcutSwitchTab => 'Ander tabblad';

  @override
  String get shortcutBack => 'Terug';

  @override
  String get shortcutBackKeys => '⌘[ of Esc';

  @override
  String get shortcutReturnKey => 'Return';

  @override
  String get shortcutOpen => 'Geselecteerd item openen';

  @override
  String get shortcutShowList => 'Sneltoetsen tonen';

  @override
  String get noCoverImage => 'Geen hoesafbeelding';

  @override
  String get inYourCollection => 'In je collectie';

  @override
  String get onYourWishlist => 'Op je verlanglijst';

  @override
  String get filterSaveTooltip => 'Filter opslaan';

  @override
  String get filterNameHint => 'Naam van het filter';

  @override
  String filterSavedSnack(String name) {
    return 'Filter \"$name\" opgeslagen';
  }

  @override
  String get filterCollectionTitle => 'Collectie filteren';

  @override
  String get filterWishlistTitle => 'Verlanglijst filteren';

  @override
  String get filterDecade => 'Decennium';

  @override
  String get filterFormat => 'Formaat';

  @override
  String get filterLabel => 'Label';

  @override
  String get filterGenre => 'Genre';

  @override
  String get filterStyle => 'Stijl';

  @override
  String get filterMediaCondition => 'Staat van de plaat';

  @override
  String get filterSleeveCondition => 'Staat van de hoes';

  @override
  String get filterTag => 'Tag';

  @override
  String get filterStorageLocation => 'Opslaglocatie';

  @override
  String get filterSyncStatus => 'Synchronisatiestatus';

  @override
  String get filterCoverImage => 'Hoesafbeelding';

  @override
  String get filterHasCover => 'Met hoes';

  @override
  String get filterNoCover => 'Zonder hoes';

  @override
  String get filterTargetPrice => 'Richtprijs';

  @override
  String get filterHasTargetPrice => 'Met richtprijs';

  @override
  String get filterNoTargetPrice => 'Zonder richtprijs';

  @override
  String get syncStatusLocalOnly => 'Opgeslagen op dit apparaat';

  @override
  String get syncStatusSynced => 'Gesynchroniseerd';

  @override
  String get syncStatusPending => 'Wacht op synchronisatie';

  @override
  String get syncStatusFailed => 'Synchronisatie mislukt';

  @override
  String get syncStatusConflict => 'Controle nodig';

  @override
  String get syncStatusOffline => 'Offline';

  @override
  String get actionRemove => 'Verwijderen';

  @override
  String get untitled => '(Zonder titel)';

  @override
  String get detailStatus => 'Status';

  @override
  String get detailCountry => 'Land';

  @override
  String get detailReleased => 'Uitgebracht';

  @override
  String get detailDiscogsId => 'Discogs-ID';

  @override
  String get detailNotes => 'Notities';

  @override
  String get detailAdded => 'Toegevoegd';

  @override
  String get detailUpdated => 'Bijgewerkt';

  @override
  String get detailRefreshFailed => 'Verversen mislukt. Probeer het opnieuw.';

  @override
  String get detailNoInternet => 'Geen internetverbinding.';

  @override
  String get detailNotesSaved => 'Notities opgeslagen.';

  @override
  String get detailRemoveFailed =>
      'Kon het item niet verwijderen. Probeer het opnieuw.';

  @override
  String get detailEditNotes => 'Notities bewerken';

  @override
  String get detailNotesSaveFailed =>
      'Kon de notities niet opslaan. Probeer het opnieuw.';

  @override
  String get detailNotFound => 'Item niet gevonden.';

  @override
  String get detailNotFoundBody =>
      'Dit item is mogelijk van je apparaat verwijderd.';

  @override
  String get detailLoadFailed => 'Kon dit item niet van je apparaat laden.';

  @override
  String get detailAlsoRemoveWantlist =>
      'Ook van mijn Discogs-wantlist verwijderen';

  @override
  String get detailDiscogsNotAffected =>
      'Je Discogs-account blijft ongewijzigd.';

  @override
  String get detailRemoveWishlistBody =>
      'Dit verwijdert het item van je Cratewise-verlanglijst.';

  @override
  String get detailTagsSaved => 'Tags opgeslagen.';

  @override
  String get detailRemoveCollectionTitle => 'Uit Cratewise verwijderen?';

  @override
  String get detailRemoveCollectionBody =>
      'Dit verwijdert het item uit je Cratewise-collectie.';

  @override
  String get detailAlsoRemoveDiscogsCollection =>
      'Ook uit mijn Discogs-collectie verwijderen';

  @override
  String get detailDiscogsCollectionNotAffected =>
      'Je Discogs-collectie blijft ongewijzigd.';

  @override
  String get detailStorageSaved => 'Opslaglocatie opgeslagen.';

  @override
  String get detailConditionsSaved => 'Staat opgeslagen.';

  @override
  String get detailCollectionItemTitle => 'Collectie-item';

  @override
  String get detailEditConditions => 'Staat bewerken';

  @override
  String get detailEditTags => 'Tags bewerken';

  @override
  String get detailEditStorage => 'Opslaglocatie bewerken';

  @override
  String get detailRemoveFromCratewise => 'Uit Cratewise verwijderen';

  @override
  String get detailConditionsSaveFailed =>
      'Kon de staat niet opslaan. Probeer het opnieuw.';

  @override
  String get detailStorageSaveFailed =>
      'Kon de opslaglocatie niet opslaan. Probeer het opnieuw.';

  @override
  String get detailAddTagHint => 'Voeg een tag toe';

  @override
  String get detailAddTag => 'Tag toevoegen';

  @override
  String get detailTagsSaveFailed =>
      'Kon de tags niet opslaan. Probeer het opnieuw.';

  @override
  String get detailPersonalNotes => 'Persoonlijke notities';

  @override
  String get detailMedia => 'Plaat';

  @override
  String get detailSleeve => 'Hoes';

  @override
  String get detailLocation => 'Locatie';

  @override
  String get detailTags => 'Tags';

  @override
  String get detailTargetPriceSaved => 'Richtprijs opgeslagen.';

  @override
  String get detailRemoveWishlistTitle => 'Van verlanglijst verwijderen?';

  @override
  String get detailWishlistItemTitle => 'Verlanglijst-item';

  @override
  String get detailAddToCollection => 'Aan collectie toevoegen';

  @override
  String get detailEditTargetPrice => 'Richtprijs bewerken';

  @override
  String get detailRemoveFromWishlist => 'Van verlanglijst verwijderen';

  @override
  String get detailInvalidPrice =>
      'Vul een geldige prijs in, of laat leeg om te wissen.';

  @override
  String get detailLeaveEmptyToClear => 'Laat leeg om te wissen';

  @override
  String get detailTargetPriceSaveFailed =>
      'Kon de richtprijs niet opslaan. Probeer het opnieuw.';

  @override
  String get detailNotSet => 'Niet ingesteld';

  @override
  String get detailAddedToCollection => 'Toegevoegd aan je collectie';

  @override
  String get detailAlreadyInCollection => 'Staat al in je collectie';

  @override
  String get detailCollectionQueued =>
      'Kon niet in collectie opslaan — staat in de wachtrij om opnieuw te proberen.';

  @override
  String get detailAddedToWishlist => 'Toegevoegd aan je verlanglijst';

  @override
  String get detailAlreadyInWishlist => 'Staat al op je verlanglijst';

  @override
  String get detailWishlistQueued =>
      'Kon niet op verlanglijst opslaan — staat in de wachtrij om opnieuw te proberen.';

  @override
  String get detailRemoveCollectionFailed =>
      'Kon niet uit collectie verwijderen. Probeer het opnieuw.';

  @override
  String get detailRemoveFromCollectionTitle => 'Uit collectie verwijderen?';

  @override
  String get detailRemovedFromCollection => 'Uit je collectie verwijderd';

  @override
  String get detailRemoveWishlistFailed =>
      'Kon niet van verlanglijst verwijderen. Probeer het opnieuw.';

  @override
  String get detailRemovedFromWishlist => 'Van je verlanglijst verwijderd';

  @override
  String get detailReleaseTitle => 'Release-details';

  @override
  String get detailRemoveFromCollection => 'Uit collectie verwijderen';

  @override
  String get detailAdding => 'Toevoegen…';

  @override
  String get detailInCollection => 'In collectie';

  @override
  String get detailAddToWishlist => 'Op verlanglijst zetten';

  @override
  String get detailInWishlist => 'Op verlanglijst';

  @override
  String get detailTracklist => 'Tracklijst';

  @override
  String get detailIdentifiers => 'Identificatiecodes';

  @override
  String get detailReleaseNotes => 'Release-notities';

  @override
  String get detailErrorNoToken =>
      'Koppel een Discogs-token in Instellingen om release-details te bekijken.';

  @override
  String get detailErrorNetwork =>
      'Geen internetverbinding. Open deze release als je online bent om hem offline te kunnen bekijken.';

  @override
  String detailCachedBanner(String date) {
    return 'Opgeslagen gegevens · laatst bijgewerkt $date';
  }

  @override
  String detailShowReleasesOf(String label) {
    return 'Toon releases van $label';
  }

  @override
  String imageXofY(int index, int count) {
    return 'Afbeelding $index van $count';
  }

  @override
  String get statsLoadFailed => 'Kon de statistieken niet laden.';

  @override
  String get statsByDecade => 'Per decennium';

  @override
  String get statsByFormat => 'Per formaat';

  @override
  String get statsByGenre => 'Per genre';

  @override
  String get statsByStyle => 'Per stijl';

  @override
  String get statsOverview => 'Overzicht';

  @override
  String get statsRecords => 'Platen';

  @override
  String get statsArtists => 'Artiesten';

  @override
  String get statsLabels => 'Labels';

  @override
  String get statsNoYear => 'Geen jaar';
}
