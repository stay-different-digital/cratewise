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

  @override
  String get ieImportCollectionDiscogs => 'Collectie importeren van Discogs';

  @override
  String get ieImportWishlistDiscogs => 'Verlanglijst importeren van Discogs';

  @override
  String get ieExportCollectionDiscogs => 'Collectie exporteren naar Discogs';

  @override
  String get ieExportWishlistDiscogs => 'Verlanglijst exporteren naar Discogs';

  @override
  String get ieExportCollectionCsv => 'Collectie exporteren naar CSV';

  @override
  String get ieExportWishlistCsv => 'Verlanglijst exporteren naar CSV';

  @override
  String get ieImportCollectionCsv => 'Collectie importeren uit CSV';

  @override
  String get ieImportWishlistCsv => 'Verlanglijst importeren uit CSV';

  @override
  String get ieViewHistory => 'Import- en exportgeschiedenis bekijken';

  @override
  String get ieRemovalsToSync => 'Verwijderingen om naar Discogs te sturen';

  @override
  String get ieCsvFiles => 'CSV-bestanden';

  @override
  String get ieHistory => 'Geschiedenis';

  @override
  String get syncReviewTitle => 'Synchronisatiewijzigingen bekijken';

  @override
  String get nounCollection => 'collectie';

  @override
  String get nounWishlist => 'verlanglijst';

  @override
  String csvChooseFileBody(String noun) {
    return 'Kies een CSV-bestand uit Cratewise of Discogs om de import van je $noun te bekijken.';
  }

  @override
  String csvRowError(int row, String message) {
    return 'Rij $row: $message';
  }

  @override
  String andMore(int count) {
    return '…en nog $count';
  }

  @override
  String get nothingToImport => 'Niets om te importeren';

  @override
  String importRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count platen importeren',
      one: '1 plaat importeren',
    );
    return '$_temp0';
  }

  @override
  String savingYour(String noun) {
    return 'Je $noun opslaan…';
  }

  @override
  String addedTo(String noun) {
    return 'Toegevoegd aan $noun';
  }

  @override
  String get importFailed => 'Importeren mislukt';

  @override
  String get csvSelectFile => 'Kies een CSV-bestand';

  @override
  String get csvChooseFile => 'Bestand kiezen';

  @override
  String get importPreview => 'Importvoorbeeld';

  @override
  String get csvFile => 'Bestand';

  @override
  String get csvTotalRows => 'Totaal aantal rijen';

  @override
  String get readyToImport => 'Klaar om te importeren';

  @override
  String get csvSkippedDuplicate => 'Overgeslagen (dubbel)';

  @override
  String get csvErrors => 'Fouten';

  @override
  String get csvValidationErrors => 'Validatiefouten';

  @override
  String get csvChooseDifferentFile => 'Ander bestand kiezen';

  @override
  String get importComplete => 'Import voltooid';

  @override
  String get countSkipped => 'Overgeslagen';

  @override
  String get countFailed => 'Mislukt';

  @override
  String get actionDone => 'Klaar';

  @override
  String get csvCouldNotRead => 'Kon dit bestand niet lezen';

  @override
  String get csvReadFailed => 'Er ging iets mis bij het lezen van het bestand.';

  @override
  String get actionTryAgain => 'Opnieuw proberen';

  @override
  String get importFromDiscogs => 'Importeren van Discogs';

  @override
  String get collectionPreview => 'Voorbeeld collectie';

  @override
  String get wishlistPreview => 'Voorbeeld verlanglijst';

  @override
  String get importRateLimited =>
      'Discogs heeft te veel verzoeken geweigerd en alle nieuwe pogingen zijn op. Wacht een minuut en probeer het opnieuw.';

  @override
  String get importNoInternet =>
      'Geen internetverbinding. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get somethingWentWrongConnection =>
      'Er ging iets mis. Controleer je verbinding en probeer het opnieuw.';

  @override
  String discogsListEmpty(String list) {
    return 'Je Discogs-$list lijkt leeg te zijn.';
  }

  @override
  String importWillLink(int count, String noun) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items staan al in je $noun en worden aan Discogs gekoppeld.',
      one: '1 item staat al in je $noun en wordt aan Discogs gekoppeld.',
    );
    return '$_temp0';
  }

  @override
  String importInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items kunnen niet worden geïmporteerd omdat er gegevens ontbreken.',
      one: '1 item kan niet worden geïmporteerd omdat er gegevens ontbreken.',
    );
    return '$_temp0';
  }

  @override
  String importPendingRemoval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items zijn hier verwijderd en wachten op verwijdering op Discogs; ze worden niet opnieuw geïmporteerd.',
      one:
          '1 item is hier verwijderd en wacht op verwijdering op Discogs; het wordt niet opnieuw geïmporteerd.',
    );
    return '$_temp0';
  }

  @override
  String importAndLink(String records, String links) {
    return '$records importeren + $links koppelen';
  }

  @override
  String linkExisting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestaande items koppelen',
      one: '1 bestaand item koppelen',
    );
    return '$_temp0';
  }

  @override
  String importingItem(int current, int total) {
    return 'Item $current van $total importeren…';
  }

  @override
  String connectToImport(String noun) {
    return 'Koppel je Discogs-account in Instellingen om je $noun te importeren.';
  }

  @override
  String exportAlreadyLinked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items zijn al gekoppeld aan je Discogs-collectie en worden overgeslagen.',
      one:
          '1 item is al gekoppeld aan je Discogs-collectie en wordt overgeslagen.',
    );
    return '$_temp0';
  }

  @override
  String exportAlreadyInWantlist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items staan al op je Discogs-wantlist en worden overgeslagen.',
      one: '1 item staat al op je Discogs-wantlist en wordt overgeslagen.',
    );
    return '$_temp0';
  }

  @override
  String exportInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items kunnen niet worden geëxporteerd omdat de Discogs-release-ID ontbreekt.',
      one:
          '1 item kan niet worden geëxporteerd omdat de Discogs-release-ID ontbreekt.',
    );
    return '$_temp0';
  }

  @override
  String get nothingToExport => 'Niets om te exporteren';

  @override
  String exportRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count platen exporteren',
      one: '1 plaat exporteren',
    );
    return '$_temp0';
  }

  @override
  String exportingItem(int current, int total) {
    return 'Item $current van $total exporteren…';
  }

  @override
  String exportingYour(String noun) {
    return 'Je $noun exporteren…';
  }

  @override
  String connectToExport(String noun) {
    return 'Koppel je Discogs-account in Instellingen om je $noun te exporteren.';
  }

  @override
  String get importTotalFound => 'Totaal gevonden';

  @override
  String get importNewItems => 'Nieuwe items';

  @override
  String get importAlreadyLinked => 'Al gekoppeld';

  @override
  String get importCannotImport => 'Kan niet importeren';

  @override
  String get importPendingRemovalLabel => 'Wacht op verwijdering';

  @override
  String get importLinkedToDiscogs => 'Gekoppeld aan Discogs';

  @override
  String get noDiscogsAccount => 'Geen Discogs-account gekoppeld';

  @override
  String get exportPreview => 'Exportvoorbeeld';

  @override
  String get exportTotalLocal => 'Totaal lokale items';

  @override
  String get readyToExport => 'Klaar om te exporteren';

  @override
  String get exportAlreadyLinkedLabel => 'Al gekoppeld aan Discogs';

  @override
  String get exportCannotExport => 'Kan niet exporteren';

  @override
  String get exportComplete => 'Export voltooid';

  @override
  String get exportAddedToDiscogs => 'Toegevoegd aan Discogs';

  @override
  String get exportNotAvailable => 'Exporteren niet beschikbaar';

  @override
  String recordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count platen',
      one: '1 plaat',
    );
    return '$_temp0';
  }

  @override
  String existingItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestaande items',
      one: '1 bestaand item',
    );
    return '$_temp0';
  }

  @override
  String get csvExportCollectionEmpty =>
      'Je collectie is leeg. Voeg eerst items toe.';

  @override
  String get csvExportWishlistEmpty =>
      'Je verlanglijst is leeg. Voeg eerst items toe.';

  @override
  String get exportFailed => 'Exporteren mislukt';

  @override
  String csvSampleRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Voorbeeldgegevens (eerste $count rijen)',
      one: 'Voorbeeldgegevens (eerste rij)',
    );
    return '$_temp0';
  }

  @override
  String exportRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rijen exporteren',
      one: '1 rij exporteren',
    );
    return '$_temp0';
  }

  @override
  String rowsExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rijen geëxporteerd',
      one: '1 rij geëxporteerd',
    );
    return '$_temp0';
  }

  @override
  String get csvFileGone => 'Bestand niet meer beschikbaar. Exporteer opnieuw.';

  @override
  String get csvRowsToExport => 'Rijen om te exporteren';

  @override
  String get csvColumns => 'Kolommen';

  @override
  String get csvNoData => 'Geen gegevens om te tonen';

  @override
  String get csvEmptyRow => '(lege rij)';

  @override
  String get csvGenerating => 'CSV maken…';

  @override
  String get csvShareAgain => 'Opnieuw delen';

  @override
  String historyShowing(int shown, int total) {
    return '$shown van $total taken';
  }

  @override
  String get historyEntryDeleted => 'Item verwijderd';

  @override
  String get actionUndo => 'Ongedaan maken';

  @override
  String get historyTitle => 'Import- en exportgeschiedenis';

  @override
  String get historyLoadMore => 'Meer laden';

  @override
  String get historyRoute => 'Route';

  @override
  String get historyStarted => 'Gestart';

  @override
  String get historyEmpty => 'Nog geen geschiedenis';

  @override
  String get historyEmptyBody => 'Import- en exporttaken verschijnen hier.';

  @override
  String get historyLoadFailed =>
      'Kon de geschiedenis niet van dit apparaat laden.';

  @override
  String get jobCompleted => 'Voltooid';

  @override
  String get jobCompletedWithErrors => 'Voltooid met fouten';

  @override
  String get jobRunning => 'Bezig';

  @override
  String get jobIdle => 'Inactief';

  @override
  String get jobValidating => 'Controleren';

  @override
  String get jobPreviewing => 'Voorbeeld';

  @override
  String get jobCancelled => 'Geannuleerd';

  @override
  String get jobAutoSync => 'Automatische synchronisatie met Discogs';

  @override
  String get jobTwoWaySync => 'Tweerichtingssynchronisatie met Discogs';

  @override
  String get jobSent => 'Verstuurd';

  @override
  String get jobExported => 'Geëxporteerd';

  @override
  String get failedClearAllTitle => 'Alle mislukte acties wissen?';

  @override
  String get failedClearAllBody =>
      'Alle mislukte acties worden definitief verwijderd. Dit kan niet ongedaan worden gemaakt.';

  @override
  String retryingXofY(int current, int total) {
    return '$current van $total opnieuw proberen…';
  }

  @override
  String get failedRetryAll => 'Alles opnieuw proberen';

  @override
  String get failedTypeRefresh => 'Release-info verversen';

  @override
  String get failedTypeCacheCover => 'Hoesafbeelding opslaan';

  @override
  String get failedTypeUpdateCollection => 'Collectie-item bijwerken';

  @override
  String get failedTypeRemoveCollection => 'Uit collectie verwijderen';

  @override
  String get failedTypeAddWishlist => 'Op verlanglijst zetten';

  @override
  String get failedTypeUpdateWishlist => 'Verlanglijst-item bijwerken';

  @override
  String get failedQueued => 'In wachtrij';

  @override
  String get failedAbandoned => 'Opgegeven';

  @override
  String get failedMsgRefreshed => 'Release-info bijgewerkt.';

  @override
  String get failedMsgNoToken =>
      'Koppel je Discogs-account om opnieuw te proberen.';

  @override
  String get failedMsgRateLimited =>
      'Te veel verzoeken — probeer het zo opnieuw.';

  @override
  String get failedMsgNetwork => 'Geen netwerk — probeer het later opnieuw.';

  @override
  String get failedMsgRefreshFailed =>
      'Verversen mislukt — probeer het later opnieuw.';

  @override
  String get failedMsgCoverCached => 'Hoesafbeelding opgeslagen.';

  @override
  String get failedMsgNoCover =>
      'Geen hoesafbeelding beschikbaar voor deze release.';

  @override
  String get failedMsgCoverFailed =>
      'Hoesafbeelding opslaan mislukt — probeer het later opnieuw.';

  @override
  String get failedMsgAddedCollection => 'Item aan collectie toegevoegd.';

  @override
  String get failedMsgAlreadyCollection => 'Staat al in je collectie.';

  @override
  String get failedMsgInvalid =>
      'Opnieuw proberen mislukt — itemgegevens zijn ongeldig.';

  @override
  String get failedMsgCollectionSaveFailed =>
      'Kon niet in collectie opslaan — probeer het later opnieuw.';

  @override
  String get failedMsgAddedWishlist => 'Item op verlanglijst gezet.';

  @override
  String get failedMsgAlreadyWishlist => 'Staat al op je verlanglijst.';

  @override
  String get failedMsgWishlistSaveFailed =>
      'Kon niet op verlanglijst opslaan — probeer het later opnieuw.';

  @override
  String get failedMsgNoRetry =>
      'Voor dit soort actie is opnieuw proberen niet mogelijk.';

  @override
  String get failedAttempts => 'Pogingen';

  @override
  String get failedLastTried => 'Laatst geprobeerd';

  @override
  String get failedEmpty => 'Geen mislukte acties';

  @override
  String get failedEmptyBody => 'Alles is bijgewerkt.';

  @override
  String get failedLoadFailed =>
      'Kon mislukte acties niet van dit apparaat laden.';

  @override
  String get pendingIntroCollection =>
      'Deze platen zijn hier verwijderd en worden na bevestiging ook uit je Discogs-collectie verwijderd.';

  @override
  String get pendingIntroWantlist =>
      'Deze platen zijn hier verwijderd en worden na bevestiging ook van je Discogs-wantlist verwijderd.';

  @override
  String get pendingIntroBoth =>
      'Deze platen zijn hier verwijderd en worden na bevestiging ook uit je Discogs-collectie en -wantlist verwijderd.';

  @override
  String pendingRemoveN(int count) {
    return '$count van Discogs verwijderen';
  }

  @override
  String removingItem(int current, int total) {
    return 'Item $current van $total verwijderen…';
  }

  @override
  String get removingFromDiscogs => 'Verwijderen van Discogs…';

  @override
  String removedFromDiscogsCount(int count) {
    return 'Verwijderd van Discogs: $count';
  }

  @override
  String couldNotRemoveCount(int count) {
    return 'Niet verwijderd: $count';
  }

  @override
  String get pendingEmptyBody =>
      'Platen die je verwijdert en ook van Discogs wilt halen, verschijnen hier.';

  @override
  String get pendingTitle => 'Te synchroniseren verwijderingen';

  @override
  String get pendingComplete => 'Verwijderen voltooid';

  @override
  String get pendingEmpty => 'Niets te verwijderen';

  @override
  String get pendingNoToken =>
      'Koppel je Discogs-account in Instellingen om verwijderingen te synchroniseren.';

  @override
  String get pendingLoadFailed => 'Kon de wachtende verwijderingen niet laden.';

  @override
  String get syncNoToken =>
      'Koppel je Discogs-account in Instellingen om te synchroniseren.';

  @override
  String syncDone(int count) {
    return '$count gesynchroniseerd.';
  }

  @override
  String syncFailedCount(int count) {
    return '$count mislukt.';
  }

  @override
  String get syncStoppedEarly =>
      'Vroegtijdig gestopt; probeer opnieuw om af te ronden.';

  @override
  String syncingXofY(int current, int total) {
    return '$current van $total synchroniseren…';
  }

  @override
  String syncNChanges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wijzigingen synchroniseren',
      one: '1 wijziging synchroniseren',
    );
    return '$_temp0';
  }

  @override
  String get syncRateLimited =>
      'Discogs is nu druk. Probeer het over een paar minuten opnieuw.';

  @override
  String get syncLoadFailed =>
      'Kon je Discogs-lijsten niet laden. Probeer het later opnieuw.';

  @override
  String get syncAllInSync => 'Alles is gesynchroniseerd.';

  @override
  String get syncKindLocalNew => 'nieuw hier';

  @override
  String get syncKindRemoteNew => 'nieuw op Discogs';

  @override
  String get syncKindLocalChanged => 'hier gewijzigd';

  @override
  String get syncKindRemoteChanged => 'gewijzigd op Discogs';

  @override
  String get syncKindPendingDeletion => 'wachten op verwijdering op Discogs';

  @override
  String get syncKindDuplicate => 'te koppelen';

  @override
  String get syncKindConflict => 'in conflict';

  @override
  String get syncKindUnsupported => 'niet ondersteund';

  @override
  String get syncDescLocalNew =>
      'Alleen in Cratewise. Wordt aan Discogs toegevoegd.';

  @override
  String get syncDescRemoteNew => 'Alleen op Discogs. Wordt hier toegevoegd.';

  @override
  String get syncDescLocalChanged =>
      'Hier gewijzigd. Wordt naar Discogs gestuurd.';

  @override
  String get syncDescRemoteChanged =>
      'Gewijzigd op Discogs. Wordt hier bijgewerkt.';

  @override
  String get syncDescPendingDeletion =>
      'Je hebt dit hier verwijderd. Ook van Discogs verwijderen?';

  @override
  String get syncDescDuplicateChoice =>
      'Staat ook op Discogs, met andere gegevens. Welke versie klopt?';

  @override
  String get syncDescDuplicate => 'Staat ook op Discogs. Wordt gekoppeld.';

  @override
  String get syncDescBothChanged => 'Hier én op Discogs gewijzigd.';

  @override
  String get syncDescRemovedOnDiscogs => 'Niet meer op Discogs.';

  @override
  String get syncDescDifferent => 'Verschilt hier en op Discogs.';

  @override
  String get syncDescUnsupported =>
      'Discogs heeft een waarde die Cratewise niet kan opslaan. Overgeslagen.';

  @override
  String syncHere(String details) {
    return 'Hier: $details';
  }

  @override
  String syncDiscogsSide(String details) {
    return 'Discogs: $details';
  }

  @override
  String get syncKeepMine => 'Mijn versie';

  @override
  String get syncUseDiscogs => 'Discogs gebruiken';

  @override
  String get syncSkip => 'Overslaan';

  @override
  String get syncEmpty => '(leeg)';

  @override
  String get syncOffline =>
      'Je bent offline. Synchroniseren met Discogs vraagt een verbinding; er is niets gewijzigd.';

  @override
  String get syncLastKnown => 'Laatst bekende lokale stand';

  @override
  String syncUnsentCollection(int count) {
    return 'Collectie-items nog niet op Discogs: $count';
  }

  @override
  String syncUnsentWishlist(int count) {
    return 'Verlanglijst-items nog niet op Discogs: $count';
  }

  @override
  String syncRemovalsWaiting(int count) {
    return 'Verwijderingen die wachten op Discogs: $count';
  }

  @override
  String dupRelease(int id) {
    return 'Release $id';
  }

  @override
  String get dupSameRelease => 'Dezelfde Discogs-release';

  @override
  String get dupSameArtistTitleYear => 'Zelfde artiest, titel en jaar';

  @override
  String get dupLoadFailed => 'Kon niet op dubbele platen controleren.';

  @override
  String get dupNone => 'Geen mogelijke dubbele platen gevonden.';

  @override
  String get dupSaveFailed => 'Opslaan mislukt. Probeer het opnieuw.';

  @override
  String get dupKeepMultiple => 'Bewaren als meerdere exemplaren';

  @override
  String savedDeleted(String name) {
    return '\"$name\" verwijderd';
  }

  @override
  String savedSubtitle(String type, String date) {
    return '$type · laatst gebruikt $date';
  }

  @override
  String get savedRename => 'Naam wijzigen';

  @override
  String get savedDelete => 'Verwijderen';

  @override
  String get savedNameHint => 'Naam';

  @override
  String get savedNoSearches => 'Nog geen opgeslagen zoekopdrachten';

  @override
  String get savedNoFilters => 'Nog geen opgeslagen filters';

  @override
  String get savedSearchesHint =>
      'Tik tijdens het zoeken op het bladwijzericoon om een zoekopdracht op te slaan.';

  @override
  String get savedFiltersHint =>
      'Tik in het filtervenster op het bladwijzericoon om een filter op te slaan.';

  @override
  String get savedTypeSearch => 'Discogs-zoekopdracht';

  @override
  String get savedTypeCollectionFilter => 'Collectiefilter';

  @override
  String get savedTypeWishlistFilter => 'Verlanglijstfilter';

  @override
  String get onboardingWelcomeTitle => 'Welkom bij Cratewise';

  @override
  String get onboardingConnectTitle => 'Discogs koppelen';

  @override
  String get onboardingImportTitle => 'Collectie importeren';

  @override
  String get onboardingWelcomeHeadline =>
      'Jouw platencollectie, overal bij de hand.';

  @override
  String get onboardingWelcomeBody =>
      'Cratewise slaat je Discogs-collectie en verlanglijst lokaal op, zodat je altijd en overal snel kunt opzoeken wat je hebt. In de volgende stappen koppel je je Discogs-account en importeer je je data.';

  @override
  String get onboardingStart => 'Aan de slag';

  @override
  String get onboardingNext => 'Volgende';

  @override
  String get onboardingImportBody =>
      'Importeer je collectie en verlanglijst vanuit Discogs. Dit haalt al je platen op en slaat ze lokaal op.';

  @override
  String get onboardingGoToImport => 'Naar Importeren en exporteren';

  @override
  String get onboardingSkip => 'Sla over';

  @override
  String get aboutTitle => 'Over Cratewise';

  @override
  String get aboutLoading => 'Laden…';

  @override
  String aboutVersion(String version) {
    return 'Versie $version';
  }

  @override
  String get aboutLegalese =>
      'Vrije software onder de GNU GPL v3.0. Gebruikt de Discogs-API. Niet verbonden aan Discogs.';

  @override
  String get feedbackTitle => 'Feedback sturen';

  @override
  String get feedbackSubtitle =>
      'Meld een probleem of deel een idee per e-mail';

  @override
  String feedbackNoMailApp(String address) {
    return 'Kon geen mail-app openen. Mail naar $address.';
  }

  @override
  String get tokenBrowserFailed =>
      'Kon de browser niet openen. Ga zelf naar discogs.com/settings/developers.';

  @override
  String get tokenInvalid =>
      'Token niet herkend. Controleer je token en probeer het opnieuw.';

  @override
  String get tokenNoInternet =>
      'Geen internetverbinding. Controleer je netwerk en probeer het opnieuw.';

  @override
  String get tokenSaveFailed =>
      'Token is geldig maar kon niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get tokenDiscogsUnreachable =>
      'Kon Discogs niet bereiken. Probeer het later opnieuw.';

  @override
  String get tokenRemoveFailed =>
      'Kon het token niet verwijderen. Probeer het opnieuw.';

  @override
  String get tokenIntro =>
      'Koppel je Discogs-account met een persoonlijk toegangstoken.';

  @override
  String tokenConnectedAs(String username) {
    return 'Gekoppeld als @$username';
  }

  @override
  String get tokenDisconnect => 'Ontkoppelen';

  @override
  String get tokenLabel => 'Persoonlijk toegangstoken';

  @override
  String get tokenHint => 'Plak je token hier';

  @override
  String get tokenHelper => 'Een Discogs-token heeft 40 tekens';

  @override
  String get tokenShow => 'Token tonen';

  @override
  String get tokenHide => 'Token verbergen';

  @override
  String get tokenValidate => 'Token controleren';

  @override
  String get tokenRemove => 'Token verwijderen';

  @override
  String get tokenValidating => 'Controleren…';

  @override
  String get tokenFindAt => 'Je token vind je op ';
}
