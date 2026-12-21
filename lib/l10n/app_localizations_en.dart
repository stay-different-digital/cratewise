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
  String get syncStatusLocalOnly => 'Saved on this device';

  @override
  String get syncStatusSynced => 'Synced';

  @override
  String get syncStatusPending => 'Waiting to sync';

  @override
  String get syncStatusFailed => 'Sync failed';

  @override
  String get syncStatusConflict => 'Needs review';

  @override
  String get syncStatusOffline => 'Offline';

  @override
  String get actionRemove => 'Remove';

  @override
  String get untitled => '(Untitled)';

  @override
  String get detailStatus => 'Status';

  @override
  String get detailCountry => 'Country';

  @override
  String get detailReleased => 'Released';

  @override
  String get detailDiscogsId => 'Discogs ID';

  @override
  String get detailNotes => 'Notes';

  @override
  String get detailAdded => 'Added';

  @override
  String get detailUpdated => 'Updated';

  @override
  String get detailRefreshFailed => 'Could not refresh. Please try again.';

  @override
  String get detailNoInternet => 'No internet connection.';

  @override
  String get detailNotesSaved => 'Notes saved.';

  @override
  String get detailRemoveFailed => 'Could not remove item. Please try again.';

  @override
  String get detailEditNotes => 'Edit notes';

  @override
  String get detailNotesSaveFailed => 'Could not save notes. Please try again.';

  @override
  String get detailNotFound => 'Item not found.';

  @override
  String get detailNotFoundBody =>
      'This item may have been removed from your device storage.';

  @override
  String get detailLoadFailed =>
      'Could not load this item from device storage.';

  @override
  String get detailAlsoRemoveWantlist => 'Also remove from my Discogs wantlist';

  @override
  String get detailDiscogsNotAffected =>
      'Your Discogs account is not affected.';

  @override
  String get detailRemoveWishlistBody =>
      'This removes the item from your Cratewise wishlist.';

  @override
  String get detailTagsSaved => 'Tags saved.';

  @override
  String get detailRemoveCollectionTitle => 'Remove from Cratewise?';

  @override
  String get detailRemoveCollectionBody =>
      'This removes the item from your Cratewise collection.';

  @override
  String get detailAlsoRemoveDiscogsCollection =>
      'Also remove from my Discogs collection';

  @override
  String get detailDiscogsCollectionNotAffected =>
      'Your Discogs collection is not affected.';

  @override
  String get detailStorageSaved => 'Storage location saved.';

  @override
  String get detailConditionsSaved => 'Conditions saved.';

  @override
  String get detailCollectionItemTitle => 'Collection Item';

  @override
  String get detailEditConditions => 'Edit conditions';

  @override
  String get detailEditTags => 'Edit tags';

  @override
  String get detailEditStorage => 'Edit storage location';

  @override
  String get detailRemoveFromCratewise => 'Remove from Cratewise';

  @override
  String get detailConditionsSaveFailed =>
      'Could not save conditions. Please try again.';

  @override
  String get detailStorageSaveFailed =>
      'Could not save storage location. Please try again.';

  @override
  String get detailAddTagHint => 'Add a tag';

  @override
  String get detailAddTag => 'Add tag';

  @override
  String get detailTagsSaveFailed => 'Could not save tags. Please try again.';

  @override
  String get detailPersonalNotes => 'Personal notes';

  @override
  String get detailMedia => 'Media';

  @override
  String get detailSleeve => 'Sleeve';

  @override
  String get detailLocation => 'Location';

  @override
  String get detailTags => 'Tags';

  @override
  String get detailTargetPriceSaved => 'Target price saved.';

  @override
  String get detailRemoveWishlistTitle => 'Remove from wishlist?';

  @override
  String get detailWishlistItemTitle => 'Wishlist Item';

  @override
  String get detailAddToCollection => 'Add to collection';

  @override
  String get detailEditTargetPrice => 'Edit target price';

  @override
  String get detailRemoveFromWishlist => 'Remove from wishlist';

  @override
  String get detailInvalidPrice =>
      'Enter a valid price, or leave empty to clear.';

  @override
  String get detailLeaveEmptyToClear => 'Leave empty to clear';

  @override
  String get detailTargetPriceSaveFailed =>
      'Could not save target price. Please try again.';

  @override
  String get detailNotSet => 'Not set';

  @override
  String get detailAddedToCollection => 'Added to your collection';

  @override
  String get detailAlreadyInCollection => 'Already in your collection';

  @override
  String get detailCollectionQueued =>
      'Could not save to collection — queued for retry.';

  @override
  String get detailAddedToWishlist => 'Added to your wishlist';

  @override
  String get detailAlreadyInWishlist => 'Already in your wishlist';

  @override
  String get detailWishlistQueued =>
      'Could not save to wishlist — queued for retry.';

  @override
  String get detailRemoveCollectionFailed =>
      'Could not remove from collection. Please try again.';

  @override
  String get detailRemoveFromCollectionTitle => 'Remove from Collection?';

  @override
  String get detailRemovedFromCollection => 'Removed from your collection';

  @override
  String get detailRemoveWishlistFailed =>
      'Could not remove from wishlist. Please try again.';

  @override
  String get detailRemovedFromWishlist => 'Removed from your wishlist';

  @override
  String get detailReleaseTitle => 'Release Detail';

  @override
  String get detailRemoveFromCollection => 'Remove from Collection';

  @override
  String get detailAdding => 'Adding…';

  @override
  String get detailInCollection => 'In Collection';

  @override
  String get detailAddToWishlist => 'Add to Wishlist';

  @override
  String get detailInWishlist => 'In Wishlist';

  @override
  String get detailTracklist => 'Tracklist';

  @override
  String get detailIdentifiers => 'Identifiers';

  @override
  String get detailReleaseNotes => 'Release Notes';

  @override
  String get detailErrorNoToken =>
      'Connect a Discogs token in Settings to view release details.';

  @override
  String get detailErrorNetwork =>
      'No internet connection. Visit this release while online to save data for offline viewing.';

  @override
  String detailCachedBanner(String date) {
    return 'Showing saved data · last updated $date';
  }

  @override
  String detailShowReleasesOf(String label) {
    return 'Show releases of $label';
  }

  @override
  String imageXofY(int index, int count) {
    return 'Image $index of $count';
  }

  @override
  String get statsLoadFailed => 'Could not load statistics.';

  @override
  String get statsByDecade => 'By decade';

  @override
  String get statsByFormat => 'By format';

  @override
  String get statsByGenre => 'By genre';

  @override
  String get statsByStyle => 'By style';

  @override
  String get statsOverview => 'Overview';

  @override
  String get statsRecords => 'Records';

  @override
  String get statsArtists => 'Artists';

  @override
  String get statsLabels => 'Labels';

  @override
  String get statsNoYear => 'No year';

  @override
  String get ieImportCollectionDiscogs => 'Import Collection from Discogs';

  @override
  String get ieImportWishlistDiscogs => 'Import Wishlist from Discogs';

  @override
  String get ieExportCollectionDiscogs => 'Export Collection to Discogs';

  @override
  String get ieExportWishlistDiscogs => 'Export Wishlist to Discogs';

  @override
  String get ieExportCollectionCsv => 'Export Collection to CSV';

  @override
  String get ieExportWishlistCsv => 'Export Wishlist to CSV';

  @override
  String get ieImportCollectionCsv => 'Import Collection from CSV';

  @override
  String get ieImportWishlistCsv => 'Import Wishlist from CSV';

  @override
  String get ieViewHistory => 'View import & export history';

  @override
  String get ieRemovalsToSync => 'Removals to sync to Discogs';

  @override
  String get ieCsvFiles => 'CSV files';

  @override
  String get ieHistory => 'History';

  @override
  String get syncReviewTitle => 'Review sync changes';

  @override
  String get nounCollection => 'collection';

  @override
  String get nounWishlist => 'wishlist';

  @override
  String csvChooseFileBody(String noun) {
    return 'Choose a CSV file exported from Cratewise or Discogs to preview your $noun import.';
  }

  @override
  String csvRowError(int row, String message) {
    return 'Row $row: $message';
  }

  @override
  String andMore(int count) {
    return '…and $count more';
  }

  @override
  String get nothingToImport => 'Nothing to import';

  @override
  String importRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $count records',
      one: 'Import 1 record',
    );
    return '$_temp0';
  }

  @override
  String savingYour(String noun) {
    return 'Saving your $noun…';
  }

  @override
  String addedTo(String noun) {
    return 'Added to $noun';
  }

  @override
  String get importFailed => 'Import failed';

  @override
  String get csvSelectFile => 'Select a CSV file';

  @override
  String get csvChooseFile => 'Choose file';

  @override
  String get importPreview => 'Import preview';

  @override
  String get csvFile => 'File';

  @override
  String get csvTotalRows => 'Total rows';

  @override
  String get readyToImport => 'Ready to import';

  @override
  String get csvSkippedDuplicate => 'Skipped (duplicate)';

  @override
  String get csvErrors => 'Errors';

  @override
  String get csvValidationErrors => 'Validation errors';

  @override
  String get csvChooseDifferentFile => 'Choose different file';

  @override
  String get importComplete => 'Import complete';

  @override
  String get countSkipped => 'Skipped';

  @override
  String get countFailed => 'Failed';

  @override
  String get actionDone => 'Done';

  @override
  String get csvCouldNotRead => 'Could not read this file';

  @override
  String get csvReadFailed => 'Something went wrong reading the file.';

  @override
  String get actionTryAgain => 'Try again';

  @override
  String get importFromDiscogs => 'Import from Discogs';

  @override
  String get collectionPreview => 'Collection preview';

  @override
  String get wishlistPreview => 'Wishlist preview';

  @override
  String get importRateLimited =>
      'Discogs rate-limited requests and all retries were exhausted. Please wait a minute and try again.';

  @override
  String get importNoInternet =>
      'No internet connection. Check your connection and try again.';

  @override
  String get somethingWentWrongConnection =>
      'Something went wrong. Check your connection and try again.';

  @override
  String discogsListEmpty(String list) {
    return 'Your Discogs $list appears to be empty.';
  }

  @override
  String importWillLink(int count, String noun) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items are already in your $noun and will be linked to Discogs.',
      one: '1 item is already in your $noun and will be linked to Discogs.',
    );
    return '$_temp0';
  }

  @override
  String importInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items cannot be imported due to missing information.',
      one: '1 item cannot be imported due to missing information.',
    );
    return '$_temp0';
  }

  @override
  String importPendingRemoval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items were deleted locally and are pending removal from Discogs; they will not be re-imported.',
      one:
          '1 item was deleted locally and is pending removal from Discogs; it will not be re-imported.',
    );
    return '$_temp0';
  }

  @override
  String importAndLink(String records, String links) {
    return 'Import $records + link $links';
  }

  @override
  String linkExisting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Link $count existing items',
      one: 'Link 1 existing item',
    );
    return '$_temp0';
  }

  @override
  String importingItem(int current, int total) {
    return 'Importing item $current of $total…';
  }

  @override
  String connectToImport(String noun) {
    return 'Connect your Discogs account in Settings to import your $noun.';
  }

  @override
  String exportAlreadyLinked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items are already linked to your Discogs collection and will be skipped.',
      one:
          '1 item is already linked to your Discogs collection and will be skipped.',
    );
    return '$_temp0';
  }

  @override
  String exportAlreadyInWantlist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items are already in your Discogs wantlist and will be skipped.',
      one: '1 item is already in your Discogs wantlist and will be skipped.',
    );
    return '$_temp0';
  }

  @override
  String exportInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items cannot be exported due to a missing Discogs release ID.',
      one: '1 item cannot be exported due to a missing Discogs release ID.',
    );
    return '$_temp0';
  }

  @override
  String get nothingToExport => 'Nothing to export';

  @override
  String exportRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Export $count records',
      one: 'Export 1 record',
    );
    return '$_temp0';
  }

  @override
  String exportingItem(int current, int total) {
    return 'Exporting item $current of $total…';
  }

  @override
  String exportingYour(String noun) {
    return 'Exporting your $noun…';
  }

  @override
  String connectToExport(String noun) {
    return 'Connect your Discogs account in Settings to export your $noun.';
  }

  @override
  String get importTotalFound => 'Total found';

  @override
  String get importNewItems => 'New items';

  @override
  String get importAlreadyLinked => 'Already linked';

  @override
  String get importCannotImport => 'Cannot import';

  @override
  String get importPendingRemovalLabel => 'Pending removal';

  @override
  String get importLinkedToDiscogs => 'Linked to Discogs';

  @override
  String get noDiscogsAccount => 'No Discogs account connected';

  @override
  String get exportPreview => 'Export preview';

  @override
  String get exportTotalLocal => 'Total local items';

  @override
  String get readyToExport => 'Ready to export';

  @override
  String get exportAlreadyLinkedLabel => 'Already linked to Discogs';

  @override
  String get exportCannotExport => 'Cannot export';

  @override
  String get exportComplete => 'Export complete';

  @override
  String get exportAddedToDiscogs => 'Added to Discogs';

  @override
  String get exportNotAvailable => 'Export not available';

  @override
  String recordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count records',
      one: '1 record',
    );
    return '$_temp0';
  }

  @override
  String existingItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count existing items',
      one: '1 existing item',
    );
    return '$_temp0';
  }

  @override
  String get csvExportCollectionEmpty =>
      'Your collection is empty. Add items before exporting.';

  @override
  String get csvExportWishlistEmpty =>
      'Your wishlist is empty. Add items before exporting.';

  @override
  String get exportFailed => 'Export failed';

  @override
  String csvSampleRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sample data (first $count rows)',
      one: 'Sample data (first row)',
    );
    return '$_temp0';
  }

  @override
  String exportRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Export $count rows',
      one: 'Export 1 row',
    );
    return '$_temp0';
  }

  @override
  String rowsExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows exported',
      one: '1 row exported',
    );
    return '$_temp0';
  }

  @override
  String get csvFileGone => 'File no longer available. Please export again.';

  @override
  String get csvRowsToExport => 'Rows to export';

  @override
  String get csvColumns => 'Columns';

  @override
  String get csvNoData => 'No data to preview';

  @override
  String get csvEmptyRow => '(empty row)';

  @override
  String get csvGenerating => 'Generating CSV…';

  @override
  String get csvShareAgain => 'Share Again';

  @override
  String historyShowing(int shown, int total) {
    return 'Showing $shown of $total jobs';
  }

  @override
  String get historyEntryDeleted => 'Entry deleted';

  @override
  String get actionUndo => 'Undo';

  @override
  String get historyTitle => 'Import & Export History';

  @override
  String get historyLoadMore => 'Load more';

  @override
  String get historyRoute => 'Route';

  @override
  String get historyStarted => 'Started';

  @override
  String get historyEmpty => 'No history yet';

  @override
  String get historyEmptyBody => 'Import and export jobs will appear here.';

  @override
  String get historyLoadFailed => 'Could not load history from device storage.';

  @override
  String get jobCompleted => 'Completed';

  @override
  String get jobCompletedWithErrors => 'Completed with errors';

  @override
  String get jobRunning => 'Running';

  @override
  String get jobIdle => 'Idle';

  @override
  String get jobValidating => 'Validating';

  @override
  String get jobPreviewing => 'Previewing';

  @override
  String get jobCancelled => 'Cancelled';

  @override
  String get jobAutoSync => 'Automatic sync with Discogs';

  @override
  String get jobTwoWaySync => 'Two-way sync with Discogs';

  @override
  String get jobSent => 'Sent';

  @override
  String get jobExported => 'Exported';

  @override
  String get failedClearAllTitle => 'Clear all failed actions?';

  @override
  String get failedClearAllBody =>
      'All failed action entries will be permanently deleted. This cannot be undone.';

  @override
  String retryingXofY(int current, int total) {
    return 'Retrying $current of $total…';
  }

  @override
  String get failedRetryAll => 'Retry All';

  @override
  String get failedTypeRefresh => 'Refresh release info';

  @override
  String get failedTypeCacheCover => 'Cache cover image';

  @override
  String get failedTypeUpdateCollection => 'Update collection item';

  @override
  String get failedTypeRemoveCollection => 'Remove from collection';

  @override
  String get failedTypeAddWishlist => 'Add to wishlist';

  @override
  String get failedTypeUpdateWishlist => 'Update wishlist item';

  @override
  String get failedQueued => 'Queued';

  @override
  String get failedAbandoned => 'Abandoned';

  @override
  String get failedMsgRefreshed => 'Release info updated.';

  @override
  String get failedMsgNoToken => 'Connect your Discogs account to retry.';

  @override
  String get failedMsgRateLimited => 'Rate limited — try again shortly.';

  @override
  String get failedMsgNetwork => 'Network unavailable — try again later.';

  @override
  String get failedMsgRefreshFailed => 'Refresh failed — try again later.';

  @override
  String get failedMsgCoverCached => 'Cover image cached.';

  @override
  String get failedMsgNoCover => 'No cover image available for this release.';

  @override
  String get failedMsgCoverFailed =>
      'Failed to cache cover image — try again later.';

  @override
  String get failedMsgAddedCollection => 'Item added to collection.';

  @override
  String get failedMsgAlreadyCollection => 'Already in your collection.';

  @override
  String get failedMsgInvalid => 'Retry failed — item data is invalid.';

  @override
  String get failedMsgCollectionSaveFailed =>
      'Could not save to collection — try again later.';

  @override
  String get failedMsgAddedWishlist => 'Item added to wishlist.';

  @override
  String get failedMsgAlreadyWishlist => 'Already in your wishlist.';

  @override
  String get failedMsgWishlistSaveFailed =>
      'Could not save to wishlist — try again later.';

  @override
  String get failedMsgNoRetry => 'No retry available for this action type.';

  @override
  String get failedAttempts => 'Attempts';

  @override
  String get failedLastTried => 'Last tried';

  @override
  String get failedEmpty => 'No failed actions';

  @override
  String get failedEmptyBody => 'Everything is up to date.';

  @override
  String get failedLoadFailed =>
      'Could not load failed actions from device storage.';

  @override
  String get pendingIntroCollection =>
      'These records were removed locally and will be removed from your Discogs collection when you confirm.';

  @override
  String get pendingIntroWantlist =>
      'These records were removed locally and will be removed from your Discogs wantlist when you confirm.';

  @override
  String get pendingIntroBoth =>
      'These records were removed locally and will be removed from your Discogs collection and wantlist when you confirm.';

  @override
  String pendingRemoveN(int count) {
    return 'Remove $count from Discogs';
  }

  @override
  String removingItem(int current, int total) {
    return 'Removing item $current of $total…';
  }

  @override
  String get removingFromDiscogs => 'Removing from Discogs…';

  @override
  String removedFromDiscogsCount(int count) {
    return 'Removed from Discogs: $count';
  }

  @override
  String couldNotRemoveCount(int count) {
    return 'Could not remove: $count';
  }

  @override
  String get pendingEmptyBody =>
      'Records you delete and choose to also remove from Discogs will appear here.';

  @override
  String get pendingTitle => 'Removals to sync';

  @override
  String get pendingComplete => 'Removals complete';

  @override
  String get pendingEmpty => 'Nothing to remove';

  @override
  String get pendingNoToken =>
      'Connect your Discogs account in Settings to sync removals.';

  @override
  String get pendingLoadFailed => 'Could not load pending removals.';

  @override
  String get syncNoToken => 'Link your Discogs account in Settings to sync.';

  @override
  String syncDone(int count) {
    return 'Synced $count.';
  }

  @override
  String syncFailedCount(int count) {
    return '$count failed.';
  }

  @override
  String get syncStoppedEarly => 'Stopped early; try again to finish.';

  @override
  String syncingXofY(int current, int total) {
    return 'Syncing $current of $total…';
  }

  @override
  String syncNChanges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sync $count changes',
      one: 'Sync 1 change',
    );
    return '$_temp0';
  }

  @override
  String get syncRateLimited =>
      'Discogs is busy right now. Please try again in a few minutes.';

  @override
  String get syncLoadFailed =>
      'Could not load your Discogs lists. Please try again later.';

  @override
  String get syncAllInSync => 'Everything is in sync.';

  @override
  String get syncKindLocalNew => 'new here';

  @override
  String get syncKindRemoteNew => 'new on Discogs';

  @override
  String get syncKindLocalChanged => 'changed here';

  @override
  String get syncKindRemoteChanged => 'changed on Discogs';

  @override
  String get syncKindPendingDeletion => 'awaiting removal on Discogs';

  @override
  String get syncKindDuplicate => 'to link';

  @override
  String get syncKindConflict => 'in conflict';

  @override
  String get syncKindUnsupported => 'not supported';

  @override
  String get syncDescLocalNew => 'Only in Cratewise. Will be added to Discogs.';

  @override
  String get syncDescRemoteNew => 'Only on Discogs. Will be added here.';

  @override
  String get syncDescLocalChanged => 'Changed here. Will be sent to Discogs.';

  @override
  String get syncDescRemoteChanged =>
      'Changed on Discogs. Will be updated here.';

  @override
  String get syncDescPendingDeletion =>
      'You deleted this here. Remove it from Discogs too?';

  @override
  String get syncDescDuplicateChoice =>
      'Also on Discogs, with different details. Which version is right?';

  @override
  String get syncDescDuplicate => 'Also on Discogs. Will be linked.';

  @override
  String get syncDescBothChanged => 'Changed here and on Discogs.';

  @override
  String get syncDescRemovedOnDiscogs => 'No longer on Discogs.';

  @override
  String get syncDescDifferent => 'Different here and on Discogs.';

  @override
  String get syncDescUnsupported =>
      'Discogs has a value Cratewise cannot store. Skipped.';

  @override
  String syncHere(String details) {
    return 'Here: $details';
  }

  @override
  String syncDiscogsSide(String details) {
    return 'Discogs: $details';
  }

  @override
  String get syncKeepMine => 'Keep mine';

  @override
  String get syncUseDiscogs => 'Use Discogs';

  @override
  String get syncSkip => 'Skip';

  @override
  String get syncEmpty => '(empty)';

  @override
  String get syncOffline =>
      'You\'re offline. Syncing with Discogs needs a connection; nothing was changed.';

  @override
  String get syncLastKnown => 'Last known local state';

  @override
  String syncUnsentCollection(int count) {
    return 'Collection items not yet on Discogs: $count';
  }

  @override
  String syncUnsentWishlist(int count) {
    return 'Wishlist items not yet on Discogs: $count';
  }

  @override
  String syncRemovalsWaiting(int count) {
    return 'Removals waiting for Discogs: $count';
  }

  @override
  String dupRelease(int id) {
    return 'Release $id';
  }

  @override
  String get dupSameRelease => 'Same Discogs release';

  @override
  String get dupSameArtistTitleYear => 'Same artist, title and year';

  @override
  String get dupLoadFailed => 'Could not check for duplicates.';

  @override
  String get dupNone => 'No possible duplicates found.';

  @override
  String get dupSaveFailed => 'Could not save. Please try again.';

  @override
  String get dupKeepMultiple => 'Keep as multiple copies';

  @override
  String savedDeleted(String name) {
    return '\"$name\" deleted';
  }

  @override
  String savedSubtitle(String type, String date) {
    return '$type · last used $date';
  }

  @override
  String get savedRename => 'Rename';

  @override
  String get savedDelete => 'Delete';

  @override
  String get savedNameHint => 'Name';

  @override
  String get savedNoSearches => 'No saved searches yet';

  @override
  String get savedNoFilters => 'No saved filters yet';

  @override
  String get savedSearchesHint =>
      'Tap the bookmark icon while searching to save a query.';

  @override
  String get savedFiltersHint =>
      'Tap the bookmark icon in the filter sheet to save a filter.';

  @override
  String get savedTypeSearch => 'Discogs search';

  @override
  String get savedTypeCollectionFilter => 'Collection filter';

  @override
  String get savedTypeWishlistFilter => 'Wishlist filter';

  @override
  String get onboardingWelcomeTitle => 'Welcome to Cratewise';

  @override
  String get onboardingConnectTitle => 'Connect Discogs';

  @override
  String get onboardingImportTitle => 'Import collection';

  @override
  String get onboardingWelcomeHeadline =>
      'Your record collection, always at hand.';

  @override
  String get onboardingWelcomeBody =>
      'Cratewise stores your Discogs collection and wishlist on your device, so you can quickly look up what you have, anywhere. In the next steps you connect your Discogs account and import your data.';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingImportBody =>
      'Import your collection and wishlist from Discogs. This fetches all your records and stores them on your device.';

  @override
  String get onboardingGoToImport => 'Go to Import & Export';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get aboutTitle => 'About Cratewise';

  @override
  String get aboutLoading => 'Loading…';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutLegalese =>
      'Free software under the GNU GPL v3.0. Uses the Discogs API. Not affiliated with Discogs.';

  @override
  String get feedbackTitle => 'Send feedback';

  @override
  String get feedbackSubtitle => 'Report a problem or share an idea by email';

  @override
  String feedbackNoMailApp(String address) {
    return 'Could not open a mail app. Email $address instead.';
  }

  @override
  String get tokenBrowserFailed =>
      'Could not open browser. Visit discogs.com/settings/developers manually.';

  @override
  String get tokenInvalid =>
      'Token not recognised. Check your token and try again.';

  @override
  String get tokenNoInternet =>
      'No internet connection. Check your network and try again.';

  @override
  String get tokenSaveFailed =>
      'Token validated but could not be saved. Try again.';

  @override
  String get tokenDiscogsUnreachable =>
      'Could not reach Discogs. Try again later.';

  @override
  String get tokenRemoveFailed => 'Could not remove token. Try again.';

  @override
  String get tokenIntro =>
      'Connect your Discogs account using a personal access token.';

  @override
  String tokenConnectedAs(String username) {
    return 'Connected as @$username';
  }

  @override
  String get tokenDisconnect => 'Disconnect';

  @override
  String get tokenLabel => 'Personal access token';

  @override
  String get tokenHint => 'Paste your token here';

  @override
  String get tokenHelper => 'Discogs personal access tokens are 40 characters';

  @override
  String get tokenShow => 'Show token';

  @override
  String get tokenHide => 'Hide token';

  @override
  String get tokenValidate => 'Validate token';

  @override
  String get tokenRemove => 'Remove token';

  @override
  String get tokenValidating => 'Validating…';

  @override
  String get tokenFindAt => 'Find your token at ';
}
