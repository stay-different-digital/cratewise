// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_nl.dart';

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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('nl'),
  ];

  /// No description provided for @navSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get navSearch;

  /// No description provided for @navCollection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get navCollection;

  /// No description provided for @navWishlist.
  ///
  /// In en, this message translates to:
  /// **'Wishlist'**
  String get navWishlist;

  /// No description provided for @navStatistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get navStatistics;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Artist, album, or label…'**
  String get searchHint;

  /// No description provided for @searchClearTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get searchClearTooltip;

  /// No description provided for @searchEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Search Discogs'**
  String get searchEmptyTitle;

  /// No description provided for @searchEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Type an artist, album, or label name to search.'**
  String get searchEmptyBody;

  /// No description provided for @searchNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get searchNoResultsTitle;

  /// No description provided for @searchNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term.'**
  String get searchNoResultsBody;

  /// No description provided for @searchSelectResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Select a result'**
  String get searchSelectResultTitle;

  /// No description provided for @searchSelectResultBody.
  ///
  /// In en, this message translates to:
  /// **'Tap a search result to view its details.'**
  String get searchSelectResultBody;

  /// No description provided for @searchFilterRelease.
  ///
  /// In en, this message translates to:
  /// **'Release'**
  String get searchFilterRelease;

  /// No description provided for @searchFilterArtist.
  ///
  /// In en, this message translates to:
  /// **'Artist'**
  String get searchFilterArtist;

  /// No description provided for @searchFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get searchFilterLabel;

  /// No description provided for @filterButtonTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filterButtonTooltip;

  /// No description provided for @searchFilterSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter search'**
  String get searchFilterSheetTitle;

  /// No description provided for @searchScopeTitle.
  ///
  /// In en, this message translates to:
  /// **'Search in'**
  String get searchScopeTitle;

  /// No description provided for @sortTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sortTitle;

  /// No description provided for @filtersClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get filtersClearAll;

  /// No description provided for @filtersApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get filtersApply;

  /// No description provided for @searchSortRelevance.
  ///
  /// In en, this message translates to:
  /// **'Relevance'**
  String get searchSortRelevance;

  /// No description provided for @sortNewestFirst.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get sortNewestFirst;

  /// No description provided for @sortOldestFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get sortOldestFirst;

  /// No description provided for @searchVinylOnly.
  ///
  /// In en, this message translates to:
  /// **'Vinyl only'**
  String get searchVinylOnly;

  /// No description provided for @searchNoResultsVinylOnlyBody.
  ///
  /// In en, this message translates to:
  /// **'No vinyl releases match this search.'**
  String get searchNoResultsVinylOnlyBody;

  /// No description provided for @searchShowAllFormats.
  ///
  /// In en, this message translates to:
  /// **'Show all formats'**
  String get searchShowAllFormats;

  /// No description provided for @cachedResultsBanner.
  ///
  /// In en, this message translates to:
  /// **'Showing saved results'**
  String get cachedResultsBanner;

  /// No description provided for @collectionSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search your collection…'**
  String get collectionSearchHint;

  /// No description provided for @collectionEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your collection is empty'**
  String get collectionEmptyTitle;

  /// No description provided for @collectionOfflineNote.
  ///
  /// In en, this message translates to:
  /// **'Your collection is saved on this device and works without internet.'**
  String get collectionOfflineNote;

  /// No description provided for @collectionNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No results for \"{query}\"'**
  String collectionNoResultsTitle(String query);

  /// No description provided for @collectionNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different artist or title.'**
  String get collectionNoResultsBody;

  /// No description provided for @wishlistSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search your wishlist…'**
  String get wishlistSearchHint;

  /// No description provided for @wishlistEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your wishlist is empty'**
  String get wishlistEmptyTitle;

  /// No description provided for @wishlistOfflineNote.
  ///
  /// In en, this message translates to:
  /// **'Your wishlist is saved on this device and works without internet.'**
  String get wishlistOfflineNote;

  /// No description provided for @wishlistNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No results for \"{query}\"'**
  String wishlistNoResultsTitle(String query);

  /// No description provided for @wishlistNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different artist or title.'**
  String get wishlistNoResultsBody;

  /// No description provided for @addViaSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Use the Search tab to find releases and add them.'**
  String get addViaSearchHint;

  /// No description provided for @calculating.
  ///
  /// In en, this message translates to:
  /// **'Calculating…'**
  String get calculating;

  /// No description provided for @settingsAutoSync.
  ///
  /// In en, this message translates to:
  /// **'Sync automatically with Discogs'**
  String get settingsAutoSync;

  /// No description provided for @settingsAutoSyncSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Records you add to your collection or wishlist are sent to your Discogs account right away.'**
  String get settingsAutoSyncSubtitle;

  /// No description provided for @settingsAutoSyncNeedsAccount.
  ///
  /// In en, this message translates to:
  /// **'Connect your Discogs account above to use this.'**
  String get settingsAutoSyncNeedsAccount;

  /// No description provided for @settingsAutoSyncTurnedOff.
  ///
  /// In en, this message translates to:
  /// **'Turned off because Discogs rejected your token. Reconnect, then turn it on again.'**
  String get settingsAutoSyncTurnedOff;

  /// No description provided for @settingsAutoSyncConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Send 1 record to Discogs?} other{Send {count} records to Discogs?}}'**
  String settingsAutoSyncConfirmTitle(int count);

  /// No description provided for @settingsAutoSyncConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Records in your collection or wishlist that are not on Discogs yet will be added to your Discogs account. Records already there are not added twice.'**
  String get settingsAutoSyncConfirmBody;

  /// No description provided for @settingsAutoSyncConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get settingsAutoSyncConfirmAction;

  /// No description provided for @settingsAutoSyncRunning.
  ///
  /// In en, this message translates to:
  /// **'Syncing with Discogs…'**
  String get settingsAutoSyncRunning;

  /// No description provided for @settingsAutoSyncLastRun.
  ///
  /// In en, this message translates to:
  /// **'Last sync {time}: {sent} sent, {added} added.'**
  String settingsAutoSyncLastRun(String time, int sent, int added);

  /// No description provided for @settingsAutoSyncLastRunProblem.
  ///
  /// In en, this message translates to:
  /// **'Last sync {time}: {problem} It will try again.'**
  String settingsAutoSyncLastRunProblem(String time, String problem);

  /// No description provided for @settingsAutoSyncProblemNoConnection.
  ///
  /// In en, this message translates to:
  /// **'No connection.'**
  String get settingsAutoSyncProblemNoConnection;

  /// No description provided for @settingsAutoSyncProblemDiscogsBusy.
  ///
  /// In en, this message translates to:
  /// **'Discogs was busy.'**
  String get settingsAutoSyncProblemDiscogsBusy;

  /// No description provided for @settingsAutoSyncProblemFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get settingsAutoSyncProblemFailed;

  /// No description provided for @settingsImportExport.
  ///
  /// In en, this message translates to:
  /// **'Import & Export'**
  String get settingsImportExport;

  /// No description provided for @settingsImportExportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Move records to and from Discogs or CSV files'**
  String get settingsImportExportSubtitle;

  /// No description provided for @settingsFailedActions.
  ///
  /// In en, this message translates to:
  /// **'Failed Actions'**
  String get settingsFailedActions;

  /// No description provided for @settingsFailedActionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View actions waiting to be retried'**
  String get settingsFailedActionsSubtitle;

  /// No description provided for @settingsThumbnailCache.
  ///
  /// In en, this message translates to:
  /// **'Thumbnail Cache'**
  String get settingsThumbnailCache;

  /// No description provided for @settingsLocalData.
  ///
  /// In en, this message translates to:
  /// **'Local data'**
  String get settingsLocalData;

  /// No description provided for @settingsClearCollection.
  ///
  /// In en, this message translates to:
  /// **'Clear collection'**
  String get settingsClearCollection;

  /// No description provided for @settingsClearWishlist.
  ///
  /// In en, this message translates to:
  /// **'Clear wishlist'**
  String get settingsClearWishlist;

  /// No description provided for @settingsTourRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart tour'**
  String get settingsTourRestart;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsLanguageSystem;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get actionClear;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageGerman.
  ///
  /// In en, this message translates to:
  /// **'Deutsch'**
  String get languageGerman;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @languageDutch.
  ///
  /// In en, this message translates to:
  /// **'Nederlands'**
  String get languageDutch;

  /// No description provided for @actionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @actionClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// No description provided for @searchSaveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Save search'**
  String get searchSaveTooltip;

  /// No description provided for @searchNameHint.
  ///
  /// In en, this message translates to:
  /// **'Search name'**
  String get searchNameHint;

  /// No description provided for @searchSavedSnack.
  ///
  /// In en, this message translates to:
  /// **'Search \"{name}\" saved'**
  String searchSavedSnack(String name);

  /// No description provided for @savedSearchesTooltip.
  ///
  /// In en, this message translates to:
  /// **'Saved searches'**
  String get savedSearchesTooltip;

  /// No description provided for @searchErrorNoToken.
  ///
  /// In en, this message translates to:
  /// **'Connect a Discogs token in Settings to search.'**
  String get searchErrorNoToken;

  /// No description provided for @searchErrorInvalidToken.
  ///
  /// In en, this message translates to:
  /// **'Your Discogs token is not valid. Go to Settings to reconnect.'**
  String get searchErrorInvalidToken;

  /// No description provided for @searchErrorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Wait a moment and try again.'**
  String get searchErrorRateLimited;

  /// No description provided for @searchErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Your collection and wishlist are still available offline.'**
  String get searchErrorNetwork;

  /// No description provided for @searchErrorStorage.
  ///
  /// In en, this message translates to:
  /// **'Could not load your saved token. Try again.'**
  String get searchErrorStorage;

  /// No description provided for @searchErrorDiscogs.
  ///
  /// In en, this message translates to:
  /// **'Could not reach Discogs. Try again.'**
  String get searchErrorDiscogs;

  /// No description provided for @retryInSeconds.
  ///
  /// In en, this message translates to:
  /// **'Retry in {seconds} s'**
  String retryInSeconds(int seconds);

  /// No description provided for @loadMoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load more — tap to retry'**
  String get loadMoreFailed;

  /// No description provided for @resultRange.
  ///
  /// In en, this message translates to:
  /// **'1–{shown} of {total}'**
  String resultRange(int shown, int total);

  /// No description provided for @savedFiltersTooltip.
  ///
  /// In en, this message translates to:
  /// **'Saved filters'**
  String get savedFiltersTooltip;

  /// No description provided for @filtersActive.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 filter active} other{{count} filters active}}'**
  String filtersActive(int count);

  /// No description provided for @collectionLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your collection from device storage.'**
  String get collectionLoadFailed;

  /// No description provided for @wishlistLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your wishlist from device storage.'**
  String get wishlistLoadFailed;

  /// No description provided for @collectionRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh your collection. Please try again.'**
  String get collectionRefreshFailed;

  /// No description provided for @wishlistRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh your wishlist. Please try again.'**
  String get wishlistRefreshFailed;

  /// No description provided for @collectionShakeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your collection is empty — add some records first.'**
  String get collectionShakeEmpty;

  /// No description provided for @wishlistShakeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your wishlist is empty — add some records first.'**
  String get wishlistShakeEmpty;

  /// No description provided for @settingsDuplicates.
  ///
  /// In en, this message translates to:
  /// **'Possible duplicates'**
  String get settingsDuplicates;

  /// No description provided for @settingsDuplicatesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review records that may be in your lists twice'**
  String get settingsDuplicatesSubtitle;

  /// No description provided for @settingsSavedSearches.
  ///
  /// In en, this message translates to:
  /// **'Saved searches & filters'**
  String get settingsSavedSearches;

  /// No description provided for @settingsSavedSearchesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your saved searches and filter sets'**
  String get settingsSavedSearchesSubtitle;

  /// No description provided for @settingsClearCollectionConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear collection?'**
  String get settingsClearCollectionConfirmTitle;

  /// No description provided for @settingsClearWishlistConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear wishlist?'**
  String get settingsClearWishlistConfirmTitle;

  /// No description provided for @settingsClearConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This permanently removes 1 item from this device. Your Discogs account is not affected.} other{This permanently removes all {count} items from this device. Your Discogs account is not affected.}}'**
  String settingsClearConfirmBody(int count);

  /// No description provided for @settingsClearedCollection.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Cleared 1 item from your collection.} other{Cleared {count} items from your collection.}}'**
  String settingsClearedCollection(int count);

  /// No description provided for @settingsClearedWishlist.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Cleared 1 item from your wishlist.} other{Cleared {count} items from your wishlist.}}'**
  String settingsClearedWishlist(int count);

  /// No description provided for @settingsClearCollectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not clear your collection.'**
  String get settingsClearCollectionFailed;

  /// No description provided for @settingsClearWishlistFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not clear your wishlist.'**
  String get settingsClearWishlistFailed;

  /// No description provided for @shortcutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Keyboard shortcuts'**
  String get shortcutsTitle;

  /// No description provided for @shortcutSwitchTab.
  ///
  /// In en, this message translates to:
  /// **'Switch tab'**
  String get shortcutSwitchTab;

  /// No description provided for @shortcutBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get shortcutBack;

  /// No description provided for @shortcutBackKeys.
  ///
  /// In en, this message translates to:
  /// **'⌘[ or Esc'**
  String get shortcutBackKeys;

  /// No description provided for @shortcutReturnKey.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get shortcutReturnKey;

  /// No description provided for @shortcutOpen.
  ///
  /// In en, this message translates to:
  /// **'Open the focused item'**
  String get shortcutOpen;

  /// No description provided for @shortcutShowList.
  ///
  /// In en, this message translates to:
  /// **'Show keyboard shortcuts'**
  String get shortcutShowList;

  /// No description provided for @noCoverImage.
  ///
  /// In en, this message translates to:
  /// **'No cover image'**
  String get noCoverImage;

  /// No description provided for @inYourCollection.
  ///
  /// In en, this message translates to:
  /// **'In your collection'**
  String get inYourCollection;

  /// No description provided for @onYourWishlist.
  ///
  /// In en, this message translates to:
  /// **'On your wishlist'**
  String get onYourWishlist;

  /// No description provided for @filterSaveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Save filter'**
  String get filterSaveTooltip;

  /// No description provided for @filterNameHint.
  ///
  /// In en, this message translates to:
  /// **'Filter name'**
  String get filterNameHint;

  /// No description provided for @filterSavedSnack.
  ///
  /// In en, this message translates to:
  /// **'Filter \"{name}\" saved'**
  String filterSavedSnack(String name);

  /// No description provided for @filterCollectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter collection'**
  String get filterCollectionTitle;

  /// No description provided for @filterWishlistTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter wishlist'**
  String get filterWishlistTitle;

  /// No description provided for @filterDecade.
  ///
  /// In en, this message translates to:
  /// **'Decade'**
  String get filterDecade;

  /// No description provided for @filterFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get filterFormat;

  /// No description provided for @filterLabel.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get filterLabel;

  /// No description provided for @filterGenre.
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get filterGenre;

  /// No description provided for @filterStyle.
  ///
  /// In en, this message translates to:
  /// **'Style'**
  String get filterStyle;

  /// No description provided for @filterMediaCondition.
  ///
  /// In en, this message translates to:
  /// **'Media condition'**
  String get filterMediaCondition;

  /// No description provided for @filterSleeveCondition.
  ///
  /// In en, this message translates to:
  /// **'Sleeve condition'**
  String get filterSleeveCondition;

  /// No description provided for @filterTag.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get filterTag;

  /// No description provided for @filterStorageLocation.
  ///
  /// In en, this message translates to:
  /// **'Storage location'**
  String get filterStorageLocation;

  /// No description provided for @filterSyncStatus.
  ///
  /// In en, this message translates to:
  /// **'Sync status'**
  String get filterSyncStatus;

  /// No description provided for @filterCoverImage.
  ///
  /// In en, this message translates to:
  /// **'Cover image'**
  String get filterCoverImage;

  /// No description provided for @filterHasCover.
  ///
  /// In en, this message translates to:
  /// **'Has cover'**
  String get filterHasCover;

  /// No description provided for @filterNoCover.
  ///
  /// In en, this message translates to:
  /// **'No cover'**
  String get filterNoCover;

  /// No description provided for @filterTargetPrice.
  ///
  /// In en, this message translates to:
  /// **'Target price'**
  String get filterTargetPrice;

  /// No description provided for @filterHasTargetPrice.
  ///
  /// In en, this message translates to:
  /// **'Has target price'**
  String get filterHasTargetPrice;

  /// No description provided for @filterNoTargetPrice.
  ///
  /// In en, this message translates to:
  /// **'No target price'**
  String get filterNoTargetPrice;

  /// No description provided for @syncStatusLocalOnly.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device'**
  String get syncStatusLocalOnly;

  /// No description provided for @syncStatusSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get syncStatusSynced;

  /// No description provided for @syncStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting to sync'**
  String get syncStatusPending;

  /// No description provided for @syncStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed'**
  String get syncStatusFailed;

  /// No description provided for @syncStatusConflict.
  ///
  /// In en, this message translates to:
  /// **'Needs review'**
  String get syncStatusConflict;

  /// No description provided for @syncStatusOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get syncStatusOffline;

  /// No description provided for @actionRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get actionRemove;

  /// No description provided for @untitled.
  ///
  /// In en, this message translates to:
  /// **'(Untitled)'**
  String get untitled;

  /// No description provided for @detailStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get detailStatus;

  /// No description provided for @detailCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get detailCountry;

  /// No description provided for @detailReleased.
  ///
  /// In en, this message translates to:
  /// **'Released'**
  String get detailReleased;

  /// No description provided for @detailDiscogsId.
  ///
  /// In en, this message translates to:
  /// **'Discogs ID'**
  String get detailDiscogsId;

  /// No description provided for @detailNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get detailNotes;

  /// No description provided for @detailAdded.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get detailAdded;

  /// No description provided for @detailUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get detailUpdated;

  /// No description provided for @detailRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh. Please try again.'**
  String get detailRefreshFailed;

  /// No description provided for @detailNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection.'**
  String get detailNoInternet;

  /// No description provided for @detailNotesSaved.
  ///
  /// In en, this message translates to:
  /// **'Notes saved.'**
  String get detailNotesSaved;

  /// No description provided for @detailRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not remove item. Please try again.'**
  String get detailRemoveFailed;

  /// No description provided for @detailEditNotes.
  ///
  /// In en, this message translates to:
  /// **'Edit notes'**
  String get detailEditNotes;

  /// No description provided for @detailNotesSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save notes. Please try again.'**
  String get detailNotesSaveFailed;

  /// No description provided for @detailNotFound.
  ///
  /// In en, this message translates to:
  /// **'Item not found.'**
  String get detailNotFound;

  /// No description provided for @detailNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This item may have been removed from your device storage.'**
  String get detailNotFoundBody;

  /// No description provided for @detailLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load this item from device storage.'**
  String get detailLoadFailed;

  /// No description provided for @detailAlsoRemoveWantlist.
  ///
  /// In en, this message translates to:
  /// **'Also remove from my Discogs wantlist'**
  String get detailAlsoRemoveWantlist;

  /// No description provided for @detailDiscogsNotAffected.
  ///
  /// In en, this message translates to:
  /// **'Your Discogs account is not affected.'**
  String get detailDiscogsNotAffected;

  /// No description provided for @detailRemoveWishlistBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the item from your Cratewise wishlist.'**
  String get detailRemoveWishlistBody;

  /// No description provided for @detailTagsSaved.
  ///
  /// In en, this message translates to:
  /// **'Tags saved.'**
  String get detailTagsSaved;

  /// No description provided for @detailRemoveCollectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from Cratewise?'**
  String get detailRemoveCollectionTitle;

  /// No description provided for @detailRemoveCollectionBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the item from your Cratewise collection.'**
  String get detailRemoveCollectionBody;

  /// No description provided for @detailAlsoRemoveDiscogsCollection.
  ///
  /// In en, this message translates to:
  /// **'Also remove from my Discogs collection'**
  String get detailAlsoRemoveDiscogsCollection;

  /// No description provided for @detailDiscogsCollectionNotAffected.
  ///
  /// In en, this message translates to:
  /// **'Your Discogs collection is not affected.'**
  String get detailDiscogsCollectionNotAffected;

  /// No description provided for @detailStorageSaved.
  ///
  /// In en, this message translates to:
  /// **'Storage location saved.'**
  String get detailStorageSaved;

  /// No description provided for @detailConditionsSaved.
  ///
  /// In en, this message translates to:
  /// **'Conditions saved.'**
  String get detailConditionsSaved;

  /// No description provided for @detailCollectionItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Collection Item'**
  String get detailCollectionItemTitle;

  /// No description provided for @detailEditConditions.
  ///
  /// In en, this message translates to:
  /// **'Edit conditions'**
  String get detailEditConditions;

  /// No description provided for @detailEditTags.
  ///
  /// In en, this message translates to:
  /// **'Edit tags'**
  String get detailEditTags;

  /// No description provided for @detailEditStorage.
  ///
  /// In en, this message translates to:
  /// **'Edit storage location'**
  String get detailEditStorage;

  /// No description provided for @detailRemoveFromCratewise.
  ///
  /// In en, this message translates to:
  /// **'Remove from Cratewise'**
  String get detailRemoveFromCratewise;

  /// No description provided for @detailConditionsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save conditions. Please try again.'**
  String get detailConditionsSaveFailed;

  /// No description provided for @detailStorageSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save storage location. Please try again.'**
  String get detailStorageSaveFailed;

  /// No description provided for @detailAddTagHint.
  ///
  /// In en, this message translates to:
  /// **'Add a tag'**
  String get detailAddTagHint;

  /// No description provided for @detailAddTag.
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get detailAddTag;

  /// No description provided for @detailTagsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save tags. Please try again.'**
  String get detailTagsSaveFailed;

  /// No description provided for @detailPersonalNotes.
  ///
  /// In en, this message translates to:
  /// **'Personal notes'**
  String get detailPersonalNotes;

  /// No description provided for @detailMedia.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get detailMedia;

  /// No description provided for @detailSleeve.
  ///
  /// In en, this message translates to:
  /// **'Sleeve'**
  String get detailSleeve;

  /// No description provided for @detailLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get detailLocation;

  /// No description provided for @detailTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get detailTags;

  /// No description provided for @detailTargetPriceSaved.
  ///
  /// In en, this message translates to:
  /// **'Target price saved.'**
  String get detailTargetPriceSaved;

  /// No description provided for @detailRemoveWishlistTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from wishlist?'**
  String get detailRemoveWishlistTitle;

  /// No description provided for @detailWishlistItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Wishlist Item'**
  String get detailWishlistItemTitle;

  /// No description provided for @detailAddToCollection.
  ///
  /// In en, this message translates to:
  /// **'Add to collection'**
  String get detailAddToCollection;

  /// No description provided for @detailEditTargetPrice.
  ///
  /// In en, this message translates to:
  /// **'Edit target price'**
  String get detailEditTargetPrice;

  /// No description provided for @detailRemoveFromWishlist.
  ///
  /// In en, this message translates to:
  /// **'Remove from wishlist'**
  String get detailRemoveFromWishlist;

  /// No description provided for @detailInvalidPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid price, or leave empty to clear.'**
  String get detailInvalidPrice;

  /// No description provided for @detailLeaveEmptyToClear.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to clear'**
  String get detailLeaveEmptyToClear;

  /// No description provided for @detailTargetPriceSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save target price. Please try again.'**
  String get detailTargetPriceSaveFailed;

  /// No description provided for @detailNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get detailNotSet;

  /// No description provided for @detailAddedToCollection.
  ///
  /// In en, this message translates to:
  /// **'Added to your collection'**
  String get detailAddedToCollection;

  /// No description provided for @detailAlreadyInCollection.
  ///
  /// In en, this message translates to:
  /// **'Already in your collection'**
  String get detailAlreadyInCollection;

  /// No description provided for @detailCollectionQueued.
  ///
  /// In en, this message translates to:
  /// **'Could not save to collection — queued for retry.'**
  String get detailCollectionQueued;

  /// No description provided for @detailAddedToWishlist.
  ///
  /// In en, this message translates to:
  /// **'Added to your wishlist'**
  String get detailAddedToWishlist;

  /// No description provided for @detailAlreadyInWishlist.
  ///
  /// In en, this message translates to:
  /// **'Already in your wishlist'**
  String get detailAlreadyInWishlist;

  /// No description provided for @detailWishlistQueued.
  ///
  /// In en, this message translates to:
  /// **'Could not save to wishlist — queued for retry.'**
  String get detailWishlistQueued;

  /// No description provided for @detailRemoveCollectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not remove from collection. Please try again.'**
  String get detailRemoveCollectionFailed;

  /// No description provided for @detailRemoveFromCollectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from Collection?'**
  String get detailRemoveFromCollectionTitle;

  /// No description provided for @detailRemovedFromCollection.
  ///
  /// In en, this message translates to:
  /// **'Removed from your collection'**
  String get detailRemovedFromCollection;

  /// No description provided for @detailRemoveWishlistFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not remove from wishlist. Please try again.'**
  String get detailRemoveWishlistFailed;

  /// No description provided for @detailRemovedFromWishlist.
  ///
  /// In en, this message translates to:
  /// **'Removed from your wishlist'**
  String get detailRemovedFromWishlist;

  /// No description provided for @detailReleaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Release Detail'**
  String get detailReleaseTitle;

  /// No description provided for @detailRemoveFromCollection.
  ///
  /// In en, this message translates to:
  /// **'Remove from Collection'**
  String get detailRemoveFromCollection;

  /// No description provided for @detailAdding.
  ///
  /// In en, this message translates to:
  /// **'Adding…'**
  String get detailAdding;

  /// No description provided for @detailInCollection.
  ///
  /// In en, this message translates to:
  /// **'In Collection'**
  String get detailInCollection;

  /// No description provided for @detailAddToWishlist.
  ///
  /// In en, this message translates to:
  /// **'Add to Wishlist'**
  String get detailAddToWishlist;

  /// No description provided for @detailInWishlist.
  ///
  /// In en, this message translates to:
  /// **'In Wishlist'**
  String get detailInWishlist;

  /// No description provided for @detailTracklist.
  ///
  /// In en, this message translates to:
  /// **'Tracklist'**
  String get detailTracklist;

  /// No description provided for @detailIdentifiers.
  ///
  /// In en, this message translates to:
  /// **'Identifiers'**
  String get detailIdentifiers;

  /// No description provided for @detailReleaseNotes.
  ///
  /// In en, this message translates to:
  /// **'Release Notes'**
  String get detailReleaseNotes;

  /// No description provided for @detailErrorNoToken.
  ///
  /// In en, this message translates to:
  /// **'Connect a Discogs token in Settings to view release details.'**
  String get detailErrorNoToken;

  /// No description provided for @detailErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Visit this release while online to save data for offline viewing.'**
  String get detailErrorNetwork;

  /// No description provided for @detailCachedBanner.
  ///
  /// In en, this message translates to:
  /// **'Showing saved data · last updated {date}'**
  String detailCachedBanner(String date);

  /// No description provided for @detailShowReleasesOf.
  ///
  /// In en, this message translates to:
  /// **'Show releases of {label}'**
  String detailShowReleasesOf(String label);

  /// No description provided for @imageXofY.
  ///
  /// In en, this message translates to:
  /// **'Image {index} of {count}'**
  String imageXofY(int index, int count);

  /// No description provided for @statsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load statistics.'**
  String get statsLoadFailed;

  /// No description provided for @statsByDecade.
  ///
  /// In en, this message translates to:
  /// **'By decade'**
  String get statsByDecade;

  /// No description provided for @statsByFormat.
  ///
  /// In en, this message translates to:
  /// **'By format'**
  String get statsByFormat;

  /// No description provided for @statsByGenre.
  ///
  /// In en, this message translates to:
  /// **'By genre'**
  String get statsByGenre;

  /// No description provided for @statsByStyle.
  ///
  /// In en, this message translates to:
  /// **'By style'**
  String get statsByStyle;

  /// No description provided for @statsOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get statsOverview;

  /// No description provided for @statsRecords.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get statsRecords;

  /// No description provided for @statsArtists.
  ///
  /// In en, this message translates to:
  /// **'Artists'**
  String get statsArtists;

  /// No description provided for @statsLabels.
  ///
  /// In en, this message translates to:
  /// **'Labels'**
  String get statsLabels;

  /// No description provided for @statsNoYear.
  ///
  /// In en, this message translates to:
  /// **'No year'**
  String get statsNoYear;

  /// No description provided for @ieImportCollectionDiscogs.
  ///
  /// In en, this message translates to:
  /// **'Import Collection from Discogs'**
  String get ieImportCollectionDiscogs;

  /// No description provided for @ieImportWishlistDiscogs.
  ///
  /// In en, this message translates to:
  /// **'Import Wishlist from Discogs'**
  String get ieImportWishlistDiscogs;

  /// No description provided for @ieExportCollectionDiscogs.
  ///
  /// In en, this message translates to:
  /// **'Export Collection to Discogs'**
  String get ieExportCollectionDiscogs;

  /// No description provided for @ieExportWishlistDiscogs.
  ///
  /// In en, this message translates to:
  /// **'Export Wishlist to Discogs'**
  String get ieExportWishlistDiscogs;

  /// No description provided for @ieExportCollectionCsv.
  ///
  /// In en, this message translates to:
  /// **'Export Collection to CSV'**
  String get ieExportCollectionCsv;

  /// No description provided for @ieExportWishlistCsv.
  ///
  /// In en, this message translates to:
  /// **'Export Wishlist to CSV'**
  String get ieExportWishlistCsv;

  /// No description provided for @ieImportCollectionCsv.
  ///
  /// In en, this message translates to:
  /// **'Import Collection from CSV'**
  String get ieImportCollectionCsv;

  /// No description provided for @ieImportWishlistCsv.
  ///
  /// In en, this message translates to:
  /// **'Import Wishlist from CSV'**
  String get ieImportWishlistCsv;

  /// No description provided for @ieViewHistory.
  ///
  /// In en, this message translates to:
  /// **'View import & export history'**
  String get ieViewHistory;

  /// No description provided for @ieRemovalsToSync.
  ///
  /// In en, this message translates to:
  /// **'Removals to sync to Discogs'**
  String get ieRemovalsToSync;

  /// No description provided for @ieCsvFiles.
  ///
  /// In en, this message translates to:
  /// **'CSV files'**
  String get ieCsvFiles;

  /// No description provided for @ieHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get ieHistory;

  /// No description provided for @syncReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review sync changes'**
  String get syncReviewTitle;

  /// No description provided for @nounCollection.
  ///
  /// In en, this message translates to:
  /// **'collection'**
  String get nounCollection;

  /// No description provided for @nounWishlist.
  ///
  /// In en, this message translates to:
  /// **'wishlist'**
  String get nounWishlist;

  /// No description provided for @csvChooseFileBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a CSV file exported from Cratewise or Discogs to preview your {noun} import.'**
  String csvChooseFileBody(String noun);

  /// No description provided for @csvRowError.
  ///
  /// In en, this message translates to:
  /// **'Row {row}: {message}'**
  String csvRowError(int row, String message);

  /// No description provided for @andMore.
  ///
  /// In en, this message translates to:
  /// **'…and {count} more'**
  String andMore(int count);

  /// No description provided for @nothingToImport.
  ///
  /// In en, this message translates to:
  /// **'Nothing to import'**
  String get nothingToImport;

  /// No description provided for @importRecords.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Import 1 record} other{Import {count} records}}'**
  String importRecords(int count);

  /// No description provided for @savingYour.
  ///
  /// In en, this message translates to:
  /// **'Saving your {noun}…'**
  String savingYour(String noun);

  /// No description provided for @addedTo.
  ///
  /// In en, this message translates to:
  /// **'Added to {noun}'**
  String addedTo(String noun);

  /// No description provided for @importFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed'**
  String get importFailed;

  /// No description provided for @csvSelectFile.
  ///
  /// In en, this message translates to:
  /// **'Select a CSV file'**
  String get csvSelectFile;

  /// No description provided for @csvChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get csvChooseFile;

  /// No description provided for @importPreview.
  ///
  /// In en, this message translates to:
  /// **'Import preview'**
  String get importPreview;

  /// No description provided for @csvFile.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get csvFile;

  /// No description provided for @csvTotalRows.
  ///
  /// In en, this message translates to:
  /// **'Total rows'**
  String get csvTotalRows;

  /// No description provided for @readyToImport.
  ///
  /// In en, this message translates to:
  /// **'Ready to import'**
  String get readyToImport;

  /// No description provided for @csvSkippedDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Skipped (duplicate)'**
  String get csvSkippedDuplicate;

  /// No description provided for @csvErrors.
  ///
  /// In en, this message translates to:
  /// **'Errors'**
  String get csvErrors;

  /// No description provided for @csvValidationErrors.
  ///
  /// In en, this message translates to:
  /// **'Validation errors'**
  String get csvValidationErrors;

  /// No description provided for @csvChooseDifferentFile.
  ///
  /// In en, this message translates to:
  /// **'Choose different file'**
  String get csvChooseDifferentFile;

  /// No description provided for @importComplete.
  ///
  /// In en, this message translates to:
  /// **'Import complete'**
  String get importComplete;

  /// No description provided for @countSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get countSkipped;

  /// No description provided for @countFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get countFailed;

  /// No description provided for @actionDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get actionDone;

  /// No description provided for @csvCouldNotRead.
  ///
  /// In en, this message translates to:
  /// **'Could not read this file'**
  String get csvCouldNotRead;

  /// No description provided for @csvReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong reading the file.'**
  String get csvReadFailed;

  /// No description provided for @actionTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get actionTryAgain;

  /// No description provided for @importFromDiscogs.
  ///
  /// In en, this message translates to:
  /// **'Import from Discogs'**
  String get importFromDiscogs;

  /// No description provided for @collectionPreview.
  ///
  /// In en, this message translates to:
  /// **'Collection preview'**
  String get collectionPreview;

  /// No description provided for @wishlistPreview.
  ///
  /// In en, this message translates to:
  /// **'Wishlist preview'**
  String get wishlistPreview;

  /// No description provided for @importRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Discogs rate-limited requests and all retries were exhausted. Please wait a minute and try again.'**
  String get importRateLimited;

  /// No description provided for @importNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your connection and try again.'**
  String get importNoInternet;

  /// No description provided for @somethingWentWrongConnection.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Check your connection and try again.'**
  String get somethingWentWrongConnection;

  /// No description provided for @discogsListEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your Discogs {list} appears to be empty.'**
  String discogsListEmpty(String list);

  /// No description provided for @importWillLink.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item is already in your {noun} and will be linked to Discogs.} other{{count} items are already in your {noun} and will be linked to Discogs.}}'**
  String importWillLink(int count, String noun);

  /// No description provided for @importInvalid.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item cannot be imported due to missing information.} other{{count} items cannot be imported due to missing information.}}'**
  String importInvalid(int count);

  /// No description provided for @importPendingRemoval.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item was deleted locally and is pending removal from Discogs; it will not be re-imported.} other{{count} items were deleted locally and are pending removal from Discogs; they will not be re-imported.}}'**
  String importPendingRemoval(int count);

  /// No description provided for @importAndLink.
  ///
  /// In en, this message translates to:
  /// **'Import {records} + link {links}'**
  String importAndLink(String records, String links);

  /// No description provided for @linkExisting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Link 1 existing item} other{Link {count} existing items}}'**
  String linkExisting(int count);

  /// No description provided for @importingItem.
  ///
  /// In en, this message translates to:
  /// **'Importing item {current} of {total}…'**
  String importingItem(int current, int total);

  /// No description provided for @connectToImport.
  ///
  /// In en, this message translates to:
  /// **'Connect your Discogs account in Settings to import your {noun}.'**
  String connectToImport(String noun);

  /// No description provided for @exportAlreadyLinked.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item is already linked to your Discogs collection and will be skipped.} other{{count} items are already linked to your Discogs collection and will be skipped.}}'**
  String exportAlreadyLinked(int count);

  /// No description provided for @exportAlreadyInWantlist.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item is already in your Discogs wantlist and will be skipped.} other{{count} items are already in your Discogs wantlist and will be skipped.}}'**
  String exportAlreadyInWantlist(int count);

  /// No description provided for @exportInvalid.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item cannot be exported due to a missing Discogs release ID.} other{{count} items cannot be exported due to a missing Discogs release ID.}}'**
  String exportInvalid(int count);

  /// No description provided for @nothingToExport.
  ///
  /// In en, this message translates to:
  /// **'Nothing to export'**
  String get nothingToExport;

  /// No description provided for @exportRecords.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Export 1 record} other{Export {count} records}}'**
  String exportRecords(int count);

  /// No description provided for @exportingItem.
  ///
  /// In en, this message translates to:
  /// **'Exporting item {current} of {total}…'**
  String exportingItem(int current, int total);

  /// No description provided for @exportingYour.
  ///
  /// In en, this message translates to:
  /// **'Exporting your {noun}…'**
  String exportingYour(String noun);

  /// No description provided for @connectToExport.
  ///
  /// In en, this message translates to:
  /// **'Connect your Discogs account in Settings to export your {noun}.'**
  String connectToExport(String noun);

  /// No description provided for @importTotalFound.
  ///
  /// In en, this message translates to:
  /// **'Total found'**
  String get importTotalFound;

  /// No description provided for @importNewItems.
  ///
  /// In en, this message translates to:
  /// **'New items'**
  String get importNewItems;

  /// No description provided for @importAlreadyLinked.
  ///
  /// In en, this message translates to:
  /// **'Already linked'**
  String get importAlreadyLinked;

  /// No description provided for @importCannotImport.
  ///
  /// In en, this message translates to:
  /// **'Cannot import'**
  String get importCannotImport;

  /// No description provided for @importPendingRemovalLabel.
  ///
  /// In en, this message translates to:
  /// **'Pending removal'**
  String get importPendingRemovalLabel;

  /// No description provided for @importLinkedToDiscogs.
  ///
  /// In en, this message translates to:
  /// **'Linked to Discogs'**
  String get importLinkedToDiscogs;

  /// No description provided for @noDiscogsAccount.
  ///
  /// In en, this message translates to:
  /// **'No Discogs account connected'**
  String get noDiscogsAccount;

  /// No description provided for @exportPreview.
  ///
  /// In en, this message translates to:
  /// **'Export preview'**
  String get exportPreview;

  /// No description provided for @exportTotalLocal.
  ///
  /// In en, this message translates to:
  /// **'Total local items'**
  String get exportTotalLocal;

  /// No description provided for @readyToExport.
  ///
  /// In en, this message translates to:
  /// **'Ready to export'**
  String get readyToExport;

  /// No description provided for @exportAlreadyLinkedLabel.
  ///
  /// In en, this message translates to:
  /// **'Already linked to Discogs'**
  String get exportAlreadyLinkedLabel;

  /// No description provided for @exportCannotExport.
  ///
  /// In en, this message translates to:
  /// **'Cannot export'**
  String get exportCannotExport;

  /// No description provided for @exportComplete.
  ///
  /// In en, this message translates to:
  /// **'Export complete'**
  String get exportComplete;

  /// No description provided for @exportAddedToDiscogs.
  ///
  /// In en, this message translates to:
  /// **'Added to Discogs'**
  String get exportAddedToDiscogs;

  /// No description provided for @exportNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Export not available'**
  String get exportNotAvailable;

  /// No description provided for @recordCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 record} other{{count} records}}'**
  String recordCount(int count);

  /// No description provided for @existingItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 existing item} other{{count} existing items}}'**
  String existingItemCount(int count);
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
      <String>['de', 'en', 'es', 'fr', 'nl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'nl':
      return AppLocalizationsNl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
