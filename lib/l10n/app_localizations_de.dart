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
}
