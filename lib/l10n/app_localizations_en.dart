// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navSearch => 'Search';

  @override
  String get navCollection => 'Collection';

  @override
  String get navWishlist => 'Wishlist';

  @override
  String get navStatistics => 'Statistics';

  @override
  String get navSettings => 'Settings';

  @override
  String get searchHint => 'Artist, album, or label…';

  @override
  String get searchClearTooltip => 'Clear search';

  @override
  String get searchEmptyTitle => 'Search Discogs';

  @override
  String get searchEmptyBody =>
      'Type an artist, album, or label name to search.';

  @override
  String get searchNoResultsTitle => 'No results';

  @override
  String get searchNoResultsBody => 'Try a different search term.';

  @override
  String get searchSelectResultTitle => 'Select a result';

  @override
  String get searchSelectResultBody =>
      'Tap a search result to view its details.';

  @override
  String get searchFilterRelease => 'Release';

  @override
  String get searchFilterArtist => 'Artist';

  @override
  String get searchFilterLabel => 'Label';

  @override
  String get filterButtonTooltip => 'Filter';

  @override
  String get searchFilterSheetTitle => 'Filter search';

  @override
  String get searchScopeTitle => 'Search in';

  @override
  String get sortTitle => 'Sort';

  @override
  String get filtersClearAll => 'Clear all';

  @override
  String get filtersApply => 'Apply';

  @override
  String get searchSortRelevance => 'Relevance';

  @override
  String get sortNewestFirst => 'Newest first';

  @override
  String get sortOldestFirst => 'Oldest first';

  @override
  String get searchVinylOnly => 'Vinyl only';

  @override
  String get searchNoResultsVinylOnlyBody =>
      'No vinyl releases match this search.';

  @override
  String get searchShowAllFormats => 'Show all formats';

  @override
  String get cachedResultsBanner => 'Showing saved results';

  @override
  String get collectionSearchHint => 'Search your collection…';

  @override
  String get collectionEmptyTitle => 'Your collection is empty';

  @override
  String get collectionOfflineNote =>
      'Your collection is saved on this device and works without internet.';

  @override
  String collectionNoResultsTitle(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String get collectionNoResultsBody => 'Try a different artist or title.';

  @override
  String get wishlistSearchHint => 'Search your wishlist…';

  @override
  String get wishlistEmptyTitle => 'Your wishlist is empty';

  @override
  String get wishlistOfflineNote =>
      'Your wishlist is saved on this device and works without internet.';

  @override
  String wishlistNoResultsTitle(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String get wishlistNoResultsBody => 'Try a different artist or title.';

  @override
  String get addViaSearchHint =>
      'Use the Search tab to find releases and add them.';

  @override
  String get calculating => 'Calculating…';

  @override
  String get settingsAutoSync => 'Sync automatically with Discogs';

  @override
  String get settingsAutoSyncSubtitle =>
      'Records you add to your collection or wishlist are sent to your Discogs account right away.';

  @override
  String get settingsAutoSyncNeedsAccount =>
      'Connect your Discogs account above to use this.';

  @override
  String get settingsAutoSyncTurnedOff =>
      'Turned off because Discogs rejected your token. Reconnect, then turn it on again.';

  @override
  String settingsAutoSyncConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Send $count records to Discogs?',
      one: 'Send 1 record to Discogs?',
    );
    return '$_temp0';
  }

  @override
  String get settingsAutoSyncConfirmBody =>
      'Records in your collection or wishlist that are not on Discogs yet will be added to your Discogs account. Records already there are not added twice.';

  @override
  String get settingsAutoSyncConfirmAction => 'Turn on';

  @override
  String get settingsAutoSyncRunning => 'Syncing with Discogs…';

  @override
  String settingsAutoSyncLastRun(String time, int sent, int added) {
    return 'Last sync $time: $sent sent, $added added.';
  }

  @override
  String settingsAutoSyncLastRunProblem(String time, String problem) {
    return 'Last sync $time: $problem It will try again.';
  }

  @override
  String get settingsAutoSyncProblemNoConnection => 'No connection.';

  @override
  String get settingsAutoSyncProblemDiscogsBusy => 'Discogs was busy.';

  @override
  String get settingsAutoSyncProblemFailed => 'Something went wrong.';

  @override
  String get settingsImportExport => 'Import & Export';

  @override
  String get settingsImportExportSubtitle =>
      'Move records to and from Discogs or CSV files';

  @override
  String get settingsFailedActions => 'Failed Actions';

  @override
  String get settingsFailedActionsSubtitle =>
      'View actions waiting to be retried';

  @override
  String get settingsThumbnailCache => 'Thumbnail Cache';

  @override
  String get settingsLocalData => 'Local data';

  @override
  String get settingsClearCollection => 'Clear collection';

  @override
  String get settingsClearWishlist => 'Clear wishlist';

  @override
  String get settingsTourRestart => 'Restart tour';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'System default';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionClear => 'Clear';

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
  String get actionSave => 'Save';

  @override
  String get actionRetry => 'Retry';

  @override
  String get actionClose => 'Close';

  @override
  String get searchSaveTooltip => 'Save search';

  @override
  String get searchNameHint => 'Search name';

  @override
  String searchSavedSnack(String name) {
    return 'Search \"$name\" saved';
  }

  @override
  String get savedSearchesTooltip => 'Saved searches';

  @override
  String get searchErrorNoToken =>
      'Connect a Discogs token in Settings to search.';

  @override
  String get searchErrorInvalidToken =>
      'Your Discogs token is not valid. Go to Settings to reconnect.';

  @override
  String get searchErrorRateLimited =>
      'Too many requests. Wait a moment and try again.';

  @override
  String get searchErrorNetwork =>
      'No internet connection. Your collection and wishlist are still available offline.';

  @override
  String get searchErrorStorage =>
      'Could not load your saved token. Try again.';

  @override
  String get searchErrorDiscogs => 'Could not reach Discogs. Try again.';

  @override
  String retryInSeconds(int seconds) {
    return 'Retry in $seconds s';
  }

  @override
  String get loadMoreFailed => 'Failed to load more — tap to retry';

  @override
  String resultRange(int shown, int total) {
    return '1–$shown of $total';
  }

  @override
  String get savedFiltersTooltip => 'Saved filters';

  @override
  String filtersActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filters active',
      one: '1 filter active',
    );
    return '$_temp0';
  }

  @override
  String get collectionLoadFailed =>
      'Could not load your collection from device storage.';

  @override
  String get wishlistLoadFailed =>
      'Could not load your wishlist from device storage.';

  @override
  String get collectionRefreshFailed =>
      'Could not refresh your collection. Please try again.';

  @override
  String get wishlistRefreshFailed =>
      'Could not refresh your wishlist. Please try again.';

  @override
  String get collectionShakeEmpty =>
      'Your collection is empty — add some records first.';

  @override
  String get wishlistShakeEmpty =>
      'Your wishlist is empty — add some records first.';

  @override
  String get settingsDuplicates => 'Possible duplicates';

  @override
  String get settingsDuplicatesSubtitle =>
      'Review records that may be in your lists twice';

  @override
  String get settingsSavedSearches => 'Saved searches & filters';

  @override
  String get settingsSavedSearchesSubtitle =>
      'Manage your saved searches and filter sets';

  @override
  String get settingsClearCollectionConfirmTitle => 'Clear collection?';

  @override
  String get settingsClearWishlistConfirmTitle => 'Clear wishlist?';

  @override
  String settingsClearConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'This permanently removes all $count items from this device. Your Discogs account is not affected.',
      one:
          'This permanently removes 1 item from this device. Your Discogs account is not affected.',
    );
    return '$_temp0';
  }

  @override
  String settingsClearedCollection(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cleared $count items from your collection.',
      one: 'Cleared 1 item from your collection.',
    );
    return '$_temp0';
  }

  @override
  String settingsClearedWishlist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cleared $count items from your wishlist.',
      one: 'Cleared 1 item from your wishlist.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearCollectionFailed =>
      'Could not clear your collection.';

  @override
  String get settingsClearWishlistFailed => 'Could not clear your wishlist.';

  @override
  String get shortcutsTitle => 'Keyboard shortcuts';

  @override
  String get shortcutSwitchTab => 'Switch tab';

  @override
  String get shortcutBack => 'Back';

  @override
  String get shortcutBackKeys => '⌘[ or Esc';

  @override
  String get shortcutReturnKey => 'Return';

  @override
  String get shortcutOpen => 'Open the focused item';

  @override
  String get shortcutShowList => 'Show keyboard shortcuts';

  @override
  String get noCoverImage => 'No cover image';

  @override
  String get inYourCollection => 'In your collection';

  @override
  String get onYourWishlist => 'On your wishlist';

  @override
  String get filterSaveTooltip => 'Save filter';

  @override
  String get filterNameHint => 'Filter name';

  @override
  String filterSavedSnack(String name) {
    return 'Filter \"$name\" saved';
  }

  @override
  String get filterCollectionTitle => 'Filter collection';

  @override
  String get filterWishlistTitle => 'Filter wishlist';

  @override
  String get filterDecade => 'Decade';

  @override
  String get filterFormat => 'Format';

  @override
  String get filterLabel => 'Label';

  @override
  String get filterGenre => 'Genre';

  @override
  String get filterStyle => 'Style';

  @override
  String get filterMediaCondition => 'Media condition';

  @override
  String get filterSleeveCondition => 'Sleeve condition';

  @override
  String get filterTag => 'Tag';

  @override
  String get filterStorageLocation => 'Storage location';

  @override
  String get filterSyncStatus => 'Sync status';

  @override
  String get filterCoverImage => 'Cover image';

  @override
  String get filterHasCover => 'Has cover';

  @override
  String get filterNoCover => 'No cover';

  @override
  String get filterTargetPrice => 'Target price';

  @override
  String get filterHasTargetPrice => 'Has target price';

  @override
  String get filterNoTargetPrice => 'No target price';

  @override
  String get syncStatusLocalOnly => 'Only on this device';

  @override
  String get syncStatusSynced => 'Synced';

  @override
  String get syncStatusPending => 'Waiting to sync';

  @override
  String get syncStatusFailed => 'Sync failed';

  @override
  String get syncStatusConflict => 'Conflict';

  @override
  String get syncStatusOffline => 'Offline';
}
