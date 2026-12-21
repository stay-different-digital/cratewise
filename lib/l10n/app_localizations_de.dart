// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get navSearch => 'Suchen';

  @override
  String get navCollection => 'Sammlung';

  @override
  String get navWishlist => 'Wunschliste';

  @override
  String get navStatistics => 'Statistiken';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get searchHint => 'Künstler, Album oder Label…';

  @override
  String get searchClearTooltip => 'Suche löschen';

  @override
  String get searchEmptyTitle => 'Discogs durchsuchen';

  @override
  String get searchEmptyBody =>
      'Gib einen Künstler-, Album- oder Labelnamen ein.';

  @override
  String get searchNoResultsTitle => 'Keine Ergebnisse';

  @override
  String get searchNoResultsBody => 'Probiere einen anderen Suchbegriff.';

  @override
  String get searchSelectResultTitle => 'Ergebnis auswählen';

  @override
  String get searchSelectResultBody =>
      'Tippe auf ein Suchergebnis, um die Details anzuzeigen.';

  @override
  String get searchFilterRelease => 'Release';

  @override
  String get searchFilterArtist => 'Künstler';

  @override
  String get searchFilterLabel => 'Label';

  @override
  String get filterButtonTooltip => 'Filter';

  @override
  String get searchFilterSheetTitle => 'Suchfilter';

  @override
  String get searchScopeTitle => 'Suchen in';

  @override
  String get sortTitle => 'Sortieren';

  @override
  String get filtersClearAll => 'Alle löschen';

  @override
  String get filtersApply => 'Anwenden';

  @override
  String get searchSortRelevance => 'Relevanz';

  @override
  String get sortNewestFirst => 'Neueste zuerst';

  @override
  String get sortOldestFirst => 'Älteste zuerst';

  @override
  String get searchVinylOnly => 'Nur Vinyl';

  @override
  String get searchNoResultsVinylOnlyBody =>
      'Keine Vinyl-Veröffentlichungen für diese Suche gefunden.';

  @override
  String get searchShowAllFormats => 'Alle Formate anzeigen';

  @override
  String get cachedResultsBanner => 'Gespeicherte Ergebnisse werden angezeigt';

  @override
  String get collectionSearchHint => 'Sammlung durchsuchen…';

  @override
  String get collectionEmptyTitle => 'Deine Sammlung ist leer';

  @override
  String get collectionOfflineNote =>
      'Deine Sammlung wird auf diesem Gerät gespeichert und funktioniert ohne Internet.';

  @override
  String collectionNoResultsTitle(String query) {
    return 'Keine Ergebnisse für «$query»';
  }

  @override
  String get collectionNoResultsBody =>
      'Probiere einen anderen Künstler oder Titel.';

  @override
  String get wishlistSearchHint => 'Wunschliste durchsuchen…';

  @override
  String get wishlistEmptyTitle => 'Deine Wunschliste ist leer';

  @override
  String get wishlistOfflineNote =>
      'Deine Wunschliste wird auf diesem Gerät gespeichert und funktioniert ohne Internet.';

  @override
  String wishlistNoResultsTitle(String query) {
    return 'Keine Ergebnisse für «$query»';
  }

  @override
  String get wishlistNoResultsBody =>
      'Probiere einen anderen Künstler oder Titel.';

  @override
  String get addViaSearchHint =>
      'Nutze den Suchen-Tab, um Releases zu finden und hinzuzufügen.';

  @override
  String get calculating => 'Wird berechnet…';

  @override
  String get settingsAutoSync => 'Automatisch mit Discogs synchronisieren';

  @override
  String get settingsAutoSyncSubtitle =>
      'Platten, die du deiner Sammlung oder Wunschliste hinzufügst, werden sofort an dein Discogs-Konto gesendet.';

  @override
  String get settingsAutoSyncNeedsAccount =>
      'Verbinde oben dein Discogs-Konto, um dies zu nutzen.';

  @override
  String get settingsAutoSyncTurnedOff =>
      'Ausgeschaltet, weil Discogs dein Token abgelehnt hat. Verbinde dich neu und schalte es dann wieder ein.';

  @override
  String settingsAutoSyncConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Platten an Discogs senden?',
      one: '1 Platte an Discogs senden?',
    );
    return '$_temp0';
  }

  @override
  String get settingsAutoSyncConfirmBody =>
      'Platten aus deiner Sammlung oder Wunschliste, die noch nicht auf Discogs sind, werden deinem Discogs-Konto hinzugefügt. Platten, die schon dort sind, werden nicht doppelt hinzugefügt.';

  @override
  String get settingsAutoSyncConfirmAction => 'Einschalten';

  @override
  String get settingsAutoSyncRunning => 'Synchronisiere mit Discogs…';

  @override
  String settingsAutoSyncLastRun(String time, int sent, int added) {
    return 'Zuletzt synchronisiert $time: $sent gesendet, $added hinzugefügt.';
  }

  @override
  String settingsAutoSyncLastRunProblem(String time, String problem) {
    return 'Letzte Synchronisierung $time: $problem Es wird erneut versucht.';
  }

  @override
  String get settingsAutoSyncProblemNoConnection => 'Keine Verbindung.';

  @override
  String get settingsAutoSyncProblemDiscogsBusy => 'Discogs war ausgelastet.';

  @override
  String get settingsAutoSyncProblemFailed => 'Etwas ist schiefgelaufen.';

  @override
  String get settingsImportExport => 'Import & Export';

  @override
  String get settingsImportExportSubtitle =>
      'Datensätze zu und von Discogs oder CSV-Dateien verschieben';

  @override
  String get settingsFailedActions => 'Fehlgeschlagene Aktionen';

  @override
  String get settingsFailedActionsSubtitle =>
      'Aktionen anzeigen, die wiederholt werden';

  @override
  String get settingsThumbnailCache => 'Thumbnail-Cache';

  @override
  String get settingsLocalData => 'Lokale Daten';

  @override
  String get settingsClearCollection => 'Sammlung löschen';

  @override
  String get settingsClearWishlist => 'Wunschliste löschen';

  @override
  String get settingsTourRestart => 'Tour neu starten';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageSystem => 'Systemstandard';

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get actionClear => 'Löschen';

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
  String get actionSave => 'Speichern';

  @override
  String get actionRetry => 'Erneut versuchen';

  @override
  String get actionClose => 'Schließen';

  @override
  String get searchSaveTooltip => 'Suche speichern';

  @override
  String get searchNameHint => 'Name der Suche';

  @override
  String searchSavedSnack(String name) {
    return 'Suche „$name“ gespeichert';
  }

  @override
  String get savedSearchesTooltip => 'Gespeicherte Suchen';

  @override
  String get searchErrorNoToken =>
      'Verbinde in den Einstellungen ein Discogs-Token, um zu suchen.';

  @override
  String get searchErrorInvalidToken =>
      'Dein Discogs-Token ist ungültig. Verbinde dich in den Einstellungen neu.';

  @override
  String get searchErrorRateLimited =>
      'Zu viele Anfragen. Warte kurz und versuche es erneut.';

  @override
  String get searchErrorNetwork =>
      'Keine Internetverbindung. Sammlung und Wunschliste sind offline weiter verfügbar.';

  @override
  String get searchErrorStorage =>
      'Gespeichertes Token konnte nicht geladen werden. Versuche es erneut.';

  @override
  String get searchErrorDiscogs =>
      'Discogs ist nicht erreichbar. Versuche es erneut.';

  @override
  String retryInSeconds(int seconds) {
    return 'Erneut in $seconds s';
  }

  @override
  String get loadMoreFailed =>
      'Weitere konnten nicht geladen werden – zum Wiederholen tippen';

  @override
  String resultRange(int shown, int total) {
    return '1–$shown von $total';
  }

  @override
  String get savedFiltersTooltip => 'Gespeicherte Filter';

  @override
  String filtersActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Filter aktiv',
      one: '1 Filter aktiv',
    );
    return '$_temp0';
  }

  @override
  String get collectionLoadFailed =>
      'Sammlung konnte nicht vom Gerät geladen werden.';

  @override
  String get wishlistLoadFailed =>
      'Wunschliste konnte nicht vom Gerät geladen werden.';

  @override
  String get collectionRefreshFailed =>
      'Sammlung konnte nicht aktualisiert werden. Bitte erneut versuchen.';

  @override
  String get wishlistRefreshFailed =>
      'Wunschliste konnte nicht aktualisiert werden. Bitte erneut versuchen.';

  @override
  String get collectionShakeEmpty =>
      'Deine Sammlung ist leer – füge zuerst Platten hinzu.';

  @override
  String get wishlistShakeEmpty =>
      'Deine Wunschliste ist leer – füge zuerst Platten hinzu.';

  @override
  String get settingsDuplicates => 'Mögliche Duplikate';

  @override
  String get settingsDuplicatesSubtitle =>
      'Prüfe Platten, die vielleicht doppelt in deinen Listen stehen';

  @override
  String get settingsSavedSearches => 'Gespeicherte Suchen und Filter';

  @override
  String get settingsSavedSearchesSubtitle =>
      'Verwalte deine gespeicherten Suchen und Filter';

  @override
  String get settingsClearCollectionConfirmTitle => 'Sammlung löschen?';

  @override
  String get settingsClearWishlistConfirmTitle => 'Wunschliste löschen?';

  @override
  String settingsClearConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Dadurch werden alle $count Einträge dauerhaft von diesem Gerät entfernt. Dein Discogs-Konto bleibt unverändert.',
      one:
          'Dadurch wird 1 Eintrag dauerhaft von diesem Gerät entfernt. Dein Discogs-Konto bleibt unverändert.',
    );
    return '$_temp0';
  }

  @override
  String settingsClearedCollection(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge aus deiner Sammlung gelöscht.',
      one: '1 Eintrag aus deiner Sammlung gelöscht.',
    );
    return '$_temp0';
  }

  @override
  String settingsClearedWishlist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge aus deiner Wunschliste gelöscht.',
      one: '1 Eintrag aus deiner Wunschliste gelöscht.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearCollectionFailed =>
      'Sammlung konnte nicht gelöscht werden.';

  @override
  String get settingsClearWishlistFailed =>
      'Wunschliste konnte nicht gelöscht werden.';

  @override
  String get shortcutsTitle => 'Tastenkürzel';

  @override
  String get shortcutSwitchTab => 'Tab wechseln';

  @override
  String get shortcutBack => 'Zurück';

  @override
  String get shortcutBackKeys => '⌘[ oder Esc';

  @override
  String get shortcutReturnKey => 'Return';

  @override
  String get shortcutOpen => 'Ausgewähltes Element öffnen';

  @override
  String get shortcutShowList => 'Tastenkürzel anzeigen';

  @override
  String get noCoverImage => 'Kein Coverbild';

  @override
  String get inYourCollection => 'In deiner Sammlung';

  @override
  String get onYourWishlist => 'Auf deiner Wunschliste';

  @override
  String get filterSaveTooltip => 'Filter speichern';

  @override
  String get filterNameHint => 'Name des Filters';

  @override
  String filterSavedSnack(String name) {
    return 'Filter „$name“ gespeichert';
  }

  @override
  String get filterCollectionTitle => 'Sammlung filtern';

  @override
  String get filterWishlistTitle => 'Wunschliste filtern';

  @override
  String get filterDecade => 'Jahrzehnt';

  @override
  String get filterFormat => 'Format';

  @override
  String get filterLabel => 'Label';

  @override
  String get filterGenre => 'Genre';

  @override
  String get filterStyle => 'Stil';

  @override
  String get filterMediaCondition => 'Zustand Tonträger';

  @override
  String get filterSleeveCondition => 'Zustand Hülle';

  @override
  String get filterTag => 'Tag';

  @override
  String get filterStorageLocation => 'Aufbewahrungsort';

  @override
  String get filterSyncStatus => 'Sync-Status';

  @override
  String get filterCoverImage => 'Coverbild';

  @override
  String get filterHasCover => 'Mit Cover';

  @override
  String get filterNoCover => 'Ohne Cover';

  @override
  String get filterTargetPrice => 'Zielpreis';

  @override
  String get filterHasTargetPrice => 'Mit Zielpreis';

  @override
  String get filterNoTargetPrice => 'Ohne Zielpreis';

  @override
  String get syncStatusLocalOnly => 'Auf diesem Gerät gespeichert';

  @override
  String get syncStatusSynced => 'Synchronisiert';

  @override
  String get syncStatusPending => 'Wartet auf Sync';

  @override
  String get syncStatusFailed => 'Sync fehlgeschlagen';

  @override
  String get syncStatusConflict => 'Prüfung nötig';

  @override
  String get syncStatusOffline => 'Offline';

  @override
  String get actionRemove => 'Entfernen';

  @override
  String get untitled => '(Ohne Titel)';

  @override
  String get detailStatus => 'Status';

  @override
  String get detailCountry => 'Land';

  @override
  String get detailReleased => 'Erschienen';

  @override
  String get detailDiscogsId => 'Discogs-ID';

  @override
  String get detailNotes => 'Notizen';

  @override
  String get detailAdded => 'Hinzugefügt';

  @override
  String get detailUpdated => 'Aktualisiert';

  @override
  String get detailRefreshFailed =>
      'Aktualisieren fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get detailNoInternet => 'Keine Internetverbindung.';

  @override
  String get detailNotesSaved => 'Notizen gespeichert.';

  @override
  String get detailRemoveFailed =>
      'Eintrag konnte nicht entfernt werden. Bitte erneut versuchen.';

  @override
  String get detailEditNotes => 'Notizen bearbeiten';

  @override
  String get detailNotesSaveFailed =>
      'Notizen konnten nicht gespeichert werden. Bitte erneut versuchen.';

  @override
  String get detailNotFound => 'Eintrag nicht gefunden.';

  @override
  String get detailNotFoundBody =>
      'Dieser Eintrag wurde möglicherweise vom Gerät entfernt.';

  @override
  String get detailLoadFailed =>
      'Eintrag konnte nicht vom Gerät geladen werden.';

  @override
  String get detailAlsoRemoveWantlist =>
      'Auch aus meiner Discogs-Wantlist entfernen';

  @override
  String get detailDiscogsNotAffected =>
      'Dein Discogs-Konto bleibt unverändert.';

  @override
  String get detailRemoveWishlistBody =>
      'Dadurch wird der Eintrag aus deiner Cratewise-Wunschliste entfernt.';

  @override
  String get detailTagsSaved => 'Tags gespeichert.';

  @override
  String get detailRemoveCollectionTitle => 'Aus Cratewise entfernen?';

  @override
  String get detailRemoveCollectionBody =>
      'Dadurch wird der Eintrag aus deiner Cratewise-Sammlung entfernt.';

  @override
  String get detailAlsoRemoveDiscogsCollection =>
      'Auch aus meiner Discogs-Sammlung entfernen';

  @override
  String get detailDiscogsCollectionNotAffected =>
      'Deine Discogs-Sammlung bleibt unverändert.';

  @override
  String get detailStorageSaved => 'Aufbewahrungsort gespeichert.';

  @override
  String get detailConditionsSaved => 'Zustand gespeichert.';

  @override
  String get detailCollectionItemTitle => 'Sammlungseintrag';

  @override
  String get detailEditConditions => 'Zustand bearbeiten';

  @override
  String get detailEditTags => 'Tags bearbeiten';

  @override
  String get detailEditStorage => 'Aufbewahrungsort bearbeiten';

  @override
  String get detailRemoveFromCratewise => 'Aus Cratewise entfernen';

  @override
  String get detailConditionsSaveFailed =>
      'Zustand konnte nicht gespeichert werden. Bitte erneut versuchen.';

  @override
  String get detailStorageSaveFailed =>
      'Aufbewahrungsort konnte nicht gespeichert werden. Bitte erneut versuchen.';

  @override
  String get detailAddTagHint => 'Tag hinzufügen';

  @override
  String get detailAddTag => 'Tag hinzufügen';

  @override
  String get detailTagsSaveFailed =>
      'Tags konnten nicht gespeichert werden. Bitte erneut versuchen.';

  @override
  String get detailPersonalNotes => 'Persönliche Notizen';

  @override
  String get detailMedia => 'Tonträger';

  @override
  String get detailSleeve => 'Hülle';

  @override
  String get detailLocation => 'Ort';

  @override
  String get detailTags => 'Tags';

  @override
  String get detailTargetPriceSaved => 'Zielpreis gespeichert.';

  @override
  String get detailRemoveWishlistTitle => 'Von der Wunschliste entfernen?';

  @override
  String get detailWishlistItemTitle => 'Wunschlisteneintrag';

  @override
  String get detailAddToCollection => 'Zur Sammlung hinzufügen';

  @override
  String get detailEditTargetPrice => 'Zielpreis bearbeiten';

  @override
  String get detailRemoveFromWishlist => 'Von der Wunschliste entfernen';

  @override
  String get detailInvalidPrice =>
      'Gib einen gültigen Preis ein oder lass das Feld leer zum Löschen.';

  @override
  String get detailLeaveEmptyToClear => 'Leer lassen zum Löschen';

  @override
  String get detailTargetPriceSaveFailed =>
      'Zielpreis konnte nicht gespeichert werden. Bitte erneut versuchen.';

  @override
  String get detailNotSet => 'Nicht festgelegt';

  @override
  String get detailAddedToCollection => 'Zu deiner Sammlung hinzugefügt';

  @override
  String get detailAlreadyInCollection => 'Bereits in deiner Sammlung';

  @override
  String get detailCollectionQueued =>
      'Speichern in der Sammlung fehlgeschlagen – wird erneut versucht.';

  @override
  String get detailAddedToWishlist => 'Zu deiner Wunschliste hinzugefügt';

  @override
  String get detailAlreadyInWishlist => 'Bereits auf deiner Wunschliste';

  @override
  String get detailWishlistQueued =>
      'Speichern auf der Wunschliste fehlgeschlagen – wird erneut versucht.';

  @override
  String get detailRemoveCollectionFailed =>
      'Entfernen aus der Sammlung fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get detailRemoveFromCollectionTitle => 'Aus der Sammlung entfernen?';

  @override
  String get detailRemovedFromCollection => 'Aus deiner Sammlung entfernt';

  @override
  String get detailRemoveWishlistFailed =>
      'Entfernen von der Wunschliste fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get detailRemovedFromWishlist => 'Von deiner Wunschliste entfernt';

  @override
  String get detailReleaseTitle => 'Release-Details';

  @override
  String get detailRemoveFromCollection => 'Aus der Sammlung entfernen';

  @override
  String get detailAdding => 'Wird hinzugefügt…';

  @override
  String get detailInCollection => 'In der Sammlung';

  @override
  String get detailAddToWishlist => 'Auf die Wunschliste';

  @override
  String get detailInWishlist => 'Auf der Wunschliste';

  @override
  String get detailTracklist => 'Titelliste';

  @override
  String get detailIdentifiers => 'Kennungen';

  @override
  String get detailReleaseNotes => 'Release-Notizen';

  @override
  String get detailErrorNoToken =>
      'Verbinde in den Einstellungen ein Discogs-Token, um Release-Details zu sehen.';

  @override
  String get detailErrorNetwork =>
      'Keine Internetverbindung. Öffne dieses Release online, um es offline ansehen zu können.';

  @override
  String detailCachedBanner(String date) {
    return 'Gespeicherte Daten · zuletzt aktualisiert $date';
  }

  @override
  String detailShowReleasesOf(String label) {
    return 'Releases von $label anzeigen';
  }

  @override
  String imageXofY(int index, int count) {
    return 'Bild $index von $count';
  }

  @override
  String get statsLoadFailed => 'Statistiken konnten nicht geladen werden.';

  @override
  String get statsByDecade => 'Nach Jahrzehnt';

  @override
  String get statsByFormat => 'Nach Format';

  @override
  String get statsByGenre => 'Nach Genre';

  @override
  String get statsByStyle => 'Nach Stil';

  @override
  String get statsOverview => 'Übersicht';

  @override
  String get statsRecords => 'Platten';

  @override
  String get statsArtists => 'Künstler';

  @override
  String get statsLabels => 'Labels';

  @override
  String get statsNoYear => 'Kein Jahr';

  @override
  String get ieImportCollectionDiscogs => 'Sammlung von Discogs importieren';

  @override
  String get ieImportWishlistDiscogs => 'Wunschliste von Discogs importieren';

  @override
  String get ieExportCollectionDiscogs => 'Sammlung zu Discogs exportieren';

  @override
  String get ieExportWishlistDiscogs => 'Wunschliste zu Discogs exportieren';

  @override
  String get ieExportCollectionCsv => 'Sammlung als CSV exportieren';

  @override
  String get ieExportWishlistCsv => 'Wunschliste als CSV exportieren';

  @override
  String get ieImportCollectionCsv => 'Sammlung aus CSV importieren';

  @override
  String get ieImportWishlistCsv => 'Wunschliste aus CSV importieren';

  @override
  String get ieViewHistory => 'Import- und Exportverlauf ansehen';

  @override
  String get ieRemovalsToSync => 'Entfernungen für Discogs';

  @override
  String get ieCsvFiles => 'CSV-Dateien';

  @override
  String get ieHistory => 'Verlauf';

  @override
  String get syncReviewTitle => 'Sync-Änderungen prüfen';

  @override
  String get nounCollection => 'Sammlung';

  @override
  String get nounWishlist => 'Wunschliste';

  @override
  String csvChooseFileBody(String noun) {
    return 'Wähle eine CSV-Datei aus Cratewise oder Discogs, um den Import deiner $noun zu prüfen.';
  }

  @override
  String csvRowError(int row, String message) {
    return 'Zeile $row: $message';
  }

  @override
  String andMore(int count) {
    return '…und $count weitere';
  }

  @override
  String get nothingToImport => 'Nichts zu importieren';

  @override
  String importRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Platten importieren',
      one: '1 Platte importieren',
    );
    return '$_temp0';
  }

  @override
  String savingYour(String noun) {
    return 'Deine $noun wird gespeichert…';
  }

  @override
  String addedTo(String noun) {
    return 'Zur $noun hinzugefügt';
  }

  @override
  String get importFailed => 'Import fehlgeschlagen';

  @override
  String get csvSelectFile => 'CSV-Datei auswählen';

  @override
  String get csvChooseFile => 'Datei wählen';

  @override
  String get importPreview => 'Import-Vorschau';

  @override
  String get csvFile => 'Datei';

  @override
  String get csvTotalRows => 'Zeilen gesamt';

  @override
  String get readyToImport => 'Bereit zum Import';

  @override
  String get csvSkippedDuplicate => 'Übersprungen (doppelt)';

  @override
  String get csvErrors => 'Fehler';

  @override
  String get csvValidationErrors => 'Validierungsfehler';

  @override
  String get csvChooseDifferentFile => 'Andere Datei wählen';

  @override
  String get importComplete => 'Import abgeschlossen';

  @override
  String get countSkipped => 'Übersprungen';

  @override
  String get countFailed => 'Fehlgeschlagen';

  @override
  String get actionDone => 'Fertig';

  @override
  String get csvCouldNotRead => 'Datei konnte nicht gelesen werden';

  @override
  String get csvReadFailed =>
      'Beim Lesen der Datei ist ein Fehler aufgetreten.';

  @override
  String get actionTryAgain => 'Erneut versuchen';

  @override
  String get importFromDiscogs => 'Von Discogs importieren';

  @override
  String get collectionPreview => 'Vorschau Sammlung';

  @override
  String get wishlistPreview => 'Vorschau Wunschliste';

  @override
  String get importRateLimited =>
      'Discogs hat zu viele Anfragen abgelehnt und alle Wiederholungen sind aufgebraucht. Warte eine Minute und versuche es erneut.';

  @override
  String get importNoInternet =>
      'Keine Internetverbindung. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get somethingWentWrongConnection =>
      'Etwas ist schiefgelaufen. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String discogsListEmpty(String list) {
    return 'Deine Discogs-$list scheint leer zu sein.';
  }

  @override
  String importWillLink(int count, String noun) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Einträge sind bereits in deiner $noun und werden mit Discogs verknüpft.',
      one:
          '1 Eintrag ist bereits in deiner $noun und wird mit Discogs verknüpft.',
    );
    return '$_temp0';
  }

  @override
  String importInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Einträge können wegen fehlender Angaben nicht importiert werden.',
      one: '1 Eintrag kann wegen fehlender Angaben nicht importiert werden.',
    );
    return '$_temp0';
  }

  @override
  String importPendingRemoval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Einträge wurden lokal gelöscht und warten auf Entfernung bei Discogs; sie werden nicht erneut importiert.',
      one:
          '1 Eintrag wurde lokal gelöscht und wartet auf Entfernung bei Discogs; er wird nicht erneut importiert.',
    );
    return '$_temp0';
  }

  @override
  String importAndLink(String records, String links) {
    return '$records importieren + $links verknüpfen';
  }

  @override
  String linkExisting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vorhandene Einträge verknüpfen',
      one: '1 vorhandenen Eintrag verknüpfen',
    );
    return '$_temp0';
  }

  @override
  String importingItem(int current, int total) {
    return 'Eintrag $current von $total wird importiert…';
  }

  @override
  String connectToImport(String noun) {
    return 'Verbinde dein Discogs-Konto in den Einstellungen, um deine $noun zu importieren.';
  }

  @override
  String exportAlreadyLinked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Einträge sind bereits mit deiner Discogs-Sammlung verknüpft und werden übersprungen.',
      one:
          '1 Eintrag ist bereits mit deiner Discogs-Sammlung verknüpft und wird übersprungen.',
    );
    return '$_temp0';
  }

  @override
  String exportAlreadyInWantlist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Einträge sind bereits auf deiner Discogs-Wantlist und werden übersprungen.',
      one:
          '1 Eintrag ist bereits auf deiner Discogs-Wantlist und wird übersprungen.',
    );
    return '$_temp0';
  }

  @override
  String exportInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Einträge können ohne Discogs-Release-ID nicht exportiert werden.',
      one: '1 Eintrag kann ohne Discogs-Release-ID nicht exportiert werden.',
    );
    return '$_temp0';
  }

  @override
  String get nothingToExport => 'Nichts zu exportieren';

  @override
  String exportRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Platten exportieren',
      one: '1 Platte exportieren',
    );
    return '$_temp0';
  }

  @override
  String exportingItem(int current, int total) {
    return 'Eintrag $current von $total wird exportiert…';
  }

  @override
  String exportingYour(String noun) {
    return 'Deine $noun wird exportiert…';
  }

  @override
  String connectToExport(String noun) {
    return 'Verbinde dein Discogs-Konto in den Einstellungen, um deine $noun zu exportieren.';
  }

  @override
  String get importTotalFound => 'Insgesamt gefunden';

  @override
  String get importNewItems => 'Neue Einträge';

  @override
  String get importAlreadyLinked => 'Bereits verknüpft';

  @override
  String get importCannotImport => 'Nicht importierbar';

  @override
  String get importPendingRemovalLabel => 'Entfernung ausstehend';

  @override
  String get importLinkedToDiscogs => 'Mit Discogs verknüpft';

  @override
  String get noDiscogsAccount => 'Kein Discogs-Konto verbunden';

  @override
  String get exportPreview => 'Export-Vorschau';

  @override
  String get exportTotalLocal => 'Lokale Einträge gesamt';

  @override
  String get readyToExport => 'Bereit zum Export';

  @override
  String get exportAlreadyLinkedLabel => 'Bereits mit Discogs verknüpft';

  @override
  String get exportCannotExport => 'Nicht exportierbar';

  @override
  String get exportComplete => 'Export abgeschlossen';

  @override
  String get exportAddedToDiscogs => 'Zu Discogs hinzugefügt';

  @override
  String get exportNotAvailable => 'Export nicht verfügbar';

  @override
  String recordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Platten',
      one: '1 Platte',
    );
    return '$_temp0';
  }

  @override
  String existingItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vorhandene Einträge',
      one: '1 vorhandenen Eintrag',
    );
    return '$_temp0';
  }

  @override
  String get csvExportCollectionEmpty =>
      'Deine Sammlung ist leer. Füge zuerst Einträge hinzu.';

  @override
  String get csvExportWishlistEmpty =>
      'Deine Wunschliste ist leer. Füge zuerst Einträge hinzu.';

  @override
  String get exportFailed => 'Export fehlgeschlagen';

  @override
  String csvSampleRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Beispieldaten (erste $count Zeilen)',
      one: 'Beispieldaten (erste Zeile)',
    );
    return '$_temp0';
  }

  @override
  String exportRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen exportieren',
      one: '1 Zeile exportieren',
    );
    return '$_temp0';
  }

  @override
  String rowsExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen exportiert',
      one: '1 Zeile exportiert',
    );
    return '$_temp0';
  }

  @override
  String get csvFileGone =>
      'Datei nicht mehr verfügbar. Bitte erneut exportieren.';

  @override
  String get csvRowsToExport => 'Zu exportierende Zeilen';

  @override
  String get csvColumns => 'Spalten';

  @override
  String get csvNoData => 'Keine Daten zur Vorschau';

  @override
  String get csvEmptyRow => '(leere Zeile)';

  @override
  String get csvGenerating => 'CSV wird erstellt…';

  @override
  String get csvShareAgain => 'Erneut teilen';

  @override
  String historyShowing(int shown, int total) {
    return '$shown von $total Vorgängen';
  }

  @override
  String get historyEntryDeleted => 'Eintrag gelöscht';

  @override
  String get actionUndo => 'Rückgängig';

  @override
  String get historyTitle => 'Import- und Exportverlauf';

  @override
  String get historyLoadMore => 'Mehr laden';

  @override
  String get historyRoute => 'Weg';

  @override
  String get historyStarted => 'Gestartet';

  @override
  String get historyEmpty => 'Noch kein Verlauf';

  @override
  String get historyEmptyBody => 'Import- und Exportvorgänge erscheinen hier.';

  @override
  String get historyLoadFailed =>
      'Verlauf konnte nicht vom Gerät geladen werden.';

  @override
  String get jobCompleted => 'Abgeschlossen';

  @override
  String get jobCompletedWithErrors => 'Mit Fehlern abgeschlossen';

  @override
  String get jobRunning => 'Läuft';

  @override
  String get jobIdle => 'Inaktiv';

  @override
  String get jobValidating => 'Wird geprüft';

  @override
  String get jobPreviewing => 'Vorschau';

  @override
  String get jobCancelled => 'Abgebrochen';

  @override
  String get jobAutoSync => 'Automatischer Sync mit Discogs';

  @override
  String get jobTwoWaySync => 'Zwei-Wege-Sync mit Discogs';

  @override
  String get jobSent => 'Gesendet';

  @override
  String get jobExported => 'Exportiert';

  @override
  String get failedClearAllTitle => 'Alle fehlgeschlagenen Aktionen löschen?';

  @override
  String get failedClearAllBody =>
      'Alle fehlgeschlagenen Aktionen werden dauerhaft gelöscht. Das kann nicht rückgängig gemacht werden.';

  @override
  String retryingXofY(int current, int total) {
    return 'Wiederhole $current von $total…';
  }

  @override
  String get failedRetryAll => 'Alle wiederholen';

  @override
  String get failedTypeRefresh => 'Release-Infos aktualisieren';

  @override
  String get failedTypeCacheCover => 'Coverbild speichern';

  @override
  String get failedTypeUpdateCollection => 'Sammlungseintrag aktualisieren';

  @override
  String get failedTypeRemoveCollection => 'Aus der Sammlung entfernen';

  @override
  String get failedTypeAddWishlist => 'Zur Wunschliste hinzufügen';

  @override
  String get failedTypeUpdateWishlist => 'Wunschlisteneintrag aktualisieren';

  @override
  String get failedQueued => 'In Warteschlange';

  @override
  String get failedAbandoned => 'Aufgegeben';

  @override
  String get failedMsgRefreshed => 'Release-Infos aktualisiert.';

  @override
  String get failedMsgNoToken =>
      'Verbinde dein Discogs-Konto, um es erneut zu versuchen.';

  @override
  String get failedMsgRateLimited =>
      'Zu viele Anfragen – gleich erneut versuchen.';

  @override
  String get failedMsgNetwork => 'Kein Netzwerk – später erneut versuchen.';

  @override
  String get failedMsgRefreshFailed =>
      'Aktualisieren fehlgeschlagen – später erneut versuchen.';

  @override
  String get failedMsgCoverCached => 'Coverbild gespeichert.';

  @override
  String get failedMsgNoCover =>
      'Für dieses Release ist kein Coverbild verfügbar.';

  @override
  String get failedMsgCoverFailed =>
      'Coverbild konnte nicht gespeichert werden – später erneut versuchen.';

  @override
  String get failedMsgAddedCollection => 'Eintrag zur Sammlung hinzugefügt.';

  @override
  String get failedMsgAlreadyCollection => 'Bereits in deiner Sammlung.';

  @override
  String get failedMsgInvalid =>
      'Wiederholung fehlgeschlagen – Eintragsdaten ungültig.';

  @override
  String get failedMsgCollectionSaveFailed =>
      'Speichern in der Sammlung fehlgeschlagen – später erneut versuchen.';

  @override
  String get failedMsgAddedWishlist => 'Eintrag zur Wunschliste hinzugefügt.';

  @override
  String get failedMsgAlreadyWishlist => 'Bereits auf deiner Wunschliste.';

  @override
  String get failedMsgWishlistSaveFailed =>
      'Speichern auf der Wunschliste fehlgeschlagen – später erneut versuchen.';

  @override
  String get failedMsgNoRetry =>
      'Für diese Aktion ist keine Wiederholung möglich.';

  @override
  String get failedAttempts => 'Versuche';

  @override
  String get failedLastTried => 'Zuletzt versucht';

  @override
  String get failedEmpty => 'Keine fehlgeschlagenen Aktionen';

  @override
  String get failedEmptyBody => 'Alles ist aktuell.';

  @override
  String get failedLoadFailed =>
      'Fehlgeschlagene Aktionen konnten nicht vom Gerät geladen werden.';

  @override
  String get pendingIntroCollection =>
      'Diese Platten wurden lokal entfernt und werden nach Bestätigung aus deiner Discogs-Sammlung entfernt.';

  @override
  String get pendingIntroWantlist =>
      'Diese Platten wurden lokal entfernt und werden nach Bestätigung von deiner Discogs-Wantlist entfernt.';

  @override
  String get pendingIntroBoth =>
      'Diese Platten wurden lokal entfernt und werden nach Bestätigung aus deiner Discogs-Sammlung und -Wantlist entfernt.';

  @override
  String pendingRemoveN(int count) {
    return '$count von Discogs entfernen';
  }

  @override
  String removingItem(int current, int total) {
    return 'Eintrag $current von $total wird entfernt…';
  }

  @override
  String get removingFromDiscogs => 'Wird von Discogs entfernt…';

  @override
  String removedFromDiscogsCount(int count) {
    return 'Von Discogs entfernt: $count';
  }

  @override
  String couldNotRemoveCount(int count) {
    return 'Nicht entfernt: $count';
  }

  @override
  String get pendingEmptyBody =>
      'Platten, die du löschst und auch bei Discogs entfernen willst, erscheinen hier.';

  @override
  String get pendingTitle => 'Zu synchronisierende Entfernungen';

  @override
  String get pendingComplete => 'Entfernen abgeschlossen';

  @override
  String get pendingEmpty => 'Nichts zu entfernen';

  @override
  String get pendingNoToken =>
      'Verbinde dein Discogs-Konto in den Einstellungen, um Entfernungen zu synchronisieren.';

  @override
  String get pendingLoadFailed =>
      'Ausstehende Entfernungen konnten nicht geladen werden.';

  @override
  String get syncNoToken =>
      'Verbinde dein Discogs-Konto in den Einstellungen, um zu synchronisieren.';

  @override
  String syncDone(int count) {
    return '$count synchronisiert.';
  }

  @override
  String syncFailedCount(int count) {
    return '$count fehlgeschlagen.';
  }

  @override
  String get syncStoppedEarly =>
      'Vorzeitig gestoppt; erneut versuchen, um abzuschließen.';

  @override
  String syncingXofY(int current, int total) {
    return 'Synchronisiere $current von $total…';
  }

  @override
  String syncNChanges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Änderungen synchronisieren',
      one: '1 Änderung synchronisieren',
    );
    return '$_temp0';
  }

  @override
  String get syncRateLimited =>
      'Discogs ist gerade ausgelastet. Versuche es in ein paar Minuten erneut.';

  @override
  String get syncLoadFailed =>
      'Deine Discogs-Listen konnten nicht geladen werden. Bitte später erneut versuchen.';

  @override
  String get syncAllInSync => 'Alles ist synchron.';

  @override
  String get syncKindLocalNew => 'neu hier';

  @override
  String get syncKindRemoteNew => 'neu bei Discogs';

  @override
  String get syncKindLocalChanged => 'hier geändert';

  @override
  String get syncKindRemoteChanged => 'bei Discogs geändert';

  @override
  String get syncKindPendingDeletion => 'warten auf Entfernung bei Discogs';

  @override
  String get syncKindDuplicate => 'zu verknüpfen';

  @override
  String get syncKindConflict => 'im Konflikt';

  @override
  String get syncKindUnsupported => 'nicht unterstützt';

  @override
  String get syncDescLocalNew =>
      'Nur in Cratewise. Wird zu Discogs hinzugefügt.';

  @override
  String get syncDescRemoteNew => 'Nur bei Discogs. Wird hier hinzugefügt.';

  @override
  String get syncDescLocalChanged => 'Hier geändert. Wird an Discogs gesendet.';

  @override
  String get syncDescRemoteChanged =>
      'Bei Discogs geändert. Wird hier aktualisiert.';

  @override
  String get syncDescPendingDeletion =>
      'Du hast das hier gelöscht. Auch bei Discogs entfernen?';

  @override
  String get syncDescDuplicateChoice =>
      'Auch bei Discogs, mit anderen Angaben. Welche Version stimmt?';

  @override
  String get syncDescDuplicate => 'Auch bei Discogs. Wird verknüpft.';

  @override
  String get syncDescBothChanged => 'Hier und bei Discogs geändert.';

  @override
  String get syncDescRemovedOnDiscogs => 'Nicht mehr bei Discogs.';

  @override
  String get syncDescDifferent => 'Hier und bei Discogs unterschiedlich.';

  @override
  String get syncDescUnsupported =>
      'Discogs hat einen Wert, den Cratewise nicht speichern kann. Übersprungen.';

  @override
  String syncHere(String details) {
    return 'Hier: $details';
  }

  @override
  String syncDiscogsSide(String details) {
    return 'Discogs: $details';
  }

  @override
  String get syncKeepMine => 'Meine behalten';

  @override
  String get syncUseDiscogs => 'Discogs nehmen';

  @override
  String get syncSkip => 'Überspringen';

  @override
  String get syncEmpty => '(leer)';

  @override
  String get syncOffline =>
      'Du bist offline. Der Sync mit Discogs braucht eine Verbindung; nichts wurde geändert.';

  @override
  String get syncLastKnown => 'Letzter bekannter lokaler Stand';

  @override
  String syncUnsentCollection(int count) {
    return 'Sammlungseinträge noch nicht bei Discogs: $count';
  }

  @override
  String syncUnsentWishlist(int count) {
    return 'Wunschlisteneinträge noch nicht bei Discogs: $count';
  }

  @override
  String syncRemovalsWaiting(int count) {
    return 'Entfernungen, die auf Discogs warten: $count';
  }

  @override
  String dupRelease(int id) {
    return 'Release $id';
  }

  @override
  String get dupSameRelease => 'Gleiches Discogs-Release';

  @override
  String get dupSameArtistTitleYear => 'Gleicher Künstler, Titel und Jahr';

  @override
  String get dupLoadFailed => 'Duplikate konnten nicht geprüft werden.';

  @override
  String get dupNone => 'Keine möglichen Duplikate gefunden.';

  @override
  String get dupSaveFailed =>
      'Speichern fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get dupKeepMultiple => 'Als mehrere Exemplare behalten';

  @override
  String savedDeleted(String name) {
    return '„$name“ gelöscht';
  }

  @override
  String savedSubtitle(String type, String date) {
    return '$type · zuletzt verwendet $date';
  }

  @override
  String get savedRename => 'Umbenennen';

  @override
  String get savedDelete => 'Löschen';

  @override
  String get savedNameHint => 'Name';

  @override
  String get savedNoSearches => 'Noch keine gespeicherten Suchen';

  @override
  String get savedNoFilters => 'Noch keine gespeicherten Filter';

  @override
  String get savedSearchesHint =>
      'Tippe beim Suchen auf das Lesezeichen-Symbol, um eine Suche zu speichern.';

  @override
  String get savedFiltersHint =>
      'Tippe im Filterbereich auf das Lesezeichen-Symbol, um einen Filter zu speichern.';

  @override
  String get savedTypeSearch => 'Discogs-Suche';

  @override
  String get savedTypeCollectionFilter => 'Sammlungsfilter';

  @override
  String get savedTypeWishlistFilter => 'Wunschlistenfilter';

  @override
  String get onboardingWelcomeTitle => 'Willkommen bei Cratewise';

  @override
  String get onboardingConnectTitle => 'Discogs verbinden';

  @override
  String get onboardingImportTitle => 'Sammlung importieren';

  @override
  String get onboardingWelcomeHeadline =>
      'Deine Plattensammlung, immer griffbereit.';

  @override
  String get onboardingWelcomeBody =>
      'Cratewise speichert deine Discogs-Sammlung und Wunschliste auf dem Gerät, damit du überall schnell nachsehen kannst, was du hast. In den nächsten Schritten verbindest du dein Discogs-Konto und importierst deine Daten.';

  @override
  String get onboardingStart => 'Los geht\'s';

  @override
  String get onboardingNext => 'Weiter';

  @override
  String get onboardingImportBody =>
      'Importiere deine Sammlung und Wunschliste von Discogs. Dabei werden alle Platten geladen und auf dem Gerät gespeichert.';

  @override
  String get onboardingGoToImport => 'Zu Import und Export';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get aboutTitle => 'Über Cratewise';

  @override
  String get aboutLoading => 'Wird geladen…';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutLegalese =>
      'Freie Software unter der GNU GPL v3.0. Nutzt die Discogs-API. Nicht mit Discogs verbunden.';

  @override
  String get feedbackTitle => 'Feedback senden';

  @override
  String get feedbackSubtitle =>
      'Melde ein Problem oder teile eine Idee per E-Mail';

  @override
  String feedbackNoMailApp(String address) {
    return 'Keine Mail-App gefunden. Schreib stattdessen an $address.';
  }

  @override
  String get tokenBrowserFailed =>
      'Browser konnte nicht geöffnet werden. Öffne discogs.com/settings/developers selbst.';

  @override
  String get tokenInvalid =>
      'Token nicht erkannt. Prüfe dein Token und versuche es erneut.';

  @override
  String get tokenNoInternet =>
      'Keine Internetverbindung. Prüfe dein Netzwerk und versuche es erneut.';

  @override
  String get tokenSaveFailed =>
      'Token gültig, konnte aber nicht gespeichert werden. Versuche es erneut.';

  @override
  String get tokenDiscogsUnreachable =>
      'Discogs ist nicht erreichbar. Versuche es später erneut.';

  @override
  String get tokenRemoveFailed =>
      'Token konnte nicht entfernt werden. Versuche es erneut.';

  @override
  String get tokenIntro =>
      'Verbinde dein Discogs-Konto mit einem persönlichen Zugriffstoken.';

  @override
  String tokenConnectedAs(String username) {
    return 'Verbunden als @$username';
  }

  @override
  String get tokenDisconnect => 'Trennen';

  @override
  String get tokenLabel => 'Persönliches Zugriffstoken';

  @override
  String get tokenHint => 'Token hier einfügen';

  @override
  String get tokenHelper => 'Discogs-Tokens haben 40 Zeichen';

  @override
  String get tokenShow => 'Token anzeigen';

  @override
  String get tokenHide => 'Token verbergen';

  @override
  String get tokenValidate => 'Token prüfen';

  @override
  String get tokenRemove => 'Token entfernen';

  @override
  String get tokenValidating => 'Wird geprüft…';

  @override
  String get tokenFindAt => 'Dein Token findest du unter ';
}
