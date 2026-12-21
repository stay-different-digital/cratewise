import 'package:cratewise/app/app_repositories.dart';
import 'package:cratewise/application/use_cases/apply_sync_changes_use_case.dart';
import 'package:cratewise/application/use_cases/fetch_sync_preview_use_case.dart';
import 'package:cratewise/domain/models/collection_item.dart';
import 'package:cratewise/domain/models/sync_fields.dart';
import 'package:cratewise/domain/models/sync_preview.dart';
import 'package:cratewise/infrastructure/local_database/app_database.dart';
import 'package:cratewise/presentation/screens/sync_preview_screen.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cratewise/app/localization_delegates.dart';
import 'package:cratewise/l10n/app_localizations.dart';

class _Fetch implements FetchSyncPreviewUseCase {
  _Fetch(this.result);
  final FetchSyncPreviewResult result;
  @override
  Future<FetchSyncPreviewResult> execute() async => result;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Apply implements ApplySyncChangesUseCase {
  Map<SyncChange, SyncChoice>? choices;
  @override
  Future<ApplySyncResult> execute(
    SyncPreview preview,
    Map<SyncChange, SyncChoice> choices, {
    void Function(int current, int total)? onProgress,
  }) async {
    this.choices = choices;
    return const ApplySyncDone(
      applied: 2,
      skipped: 0,
      failed: 0,
      stoppedEarly: false,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

const _conflict = SyncChange(
  kind: SyncChangeKind.conflict,
  reason: SyncConflictReason.bothChanged,
  releaseId: 1,
  artist: 'Miles Davis',
  title: 'Kind of Blue',
  localId: 'a',
  local: SyncFields(notes: 'mine'),
  remote: SyncFields(notes: 'theirs'),
);

const _remoteNew = SyncChange(
  kind: SyncChangeKind.remoteNew,
  releaseId: 2,
  artist: 'John Coltrane',
  title: 'Blue Train',
  remote: SyncFields(),
);

Future<AppDatabase> _pump(
  WidgetTester tester,
  FetchSyncPreviewResult r, {
  Locale? locale,
}) async {
  final db = AppDatabase(NativeDatabase.memory());
  addTearDown(db.close);
  await tester.pumpWidget(
    AppRepositoriesScope(
      repositories: AppRepositories(db),
      child: MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: locale,
        home: SyncPreviewScreen(fetchUseCase: _Fetch(r)),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return db;
}

void main() {
  testWidgets('German fits a 320 px screen (US-181)', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pump(
      tester,
      const SyncPreviewReady(
        SyncPreview(
          collection: [_conflict, _remoteNew],
          wishlist: [_conflict, _remoteNew],
        ),
      ),
      locale: const Locale('de'),
    );
    expect(find.text('Sammlung'), findsOneWidget);
  });

  testWidgets('shows counts, both sides of a conflict and its choices', (
    tester,
  ) async {
    await _pump(
      tester,
      const SyncPreviewReady(
        SyncPreview(collection: [_conflict, _remoteNew], wishlist: []),
      ),
    );
    expect(find.text('Collection'), findsOneWidget);
    expect(find.text('1 in conflict · 1 new on Discogs'), findsOneWidget);
    expect(find.textContaining('Here: "mine"'), findsOneWidget);
    expect(find.textContaining('Discogs: "theirs"'), findsOneWidget);
    // Only the conflict asks for a choice; it starts on Skip.
    expect(find.byType(SegmentedButton<SyncChoice>), findsOneWidget);
    SegmentedButton<SyncChoice> button() =>
        tester.widget(find.byType(SegmentedButton<SyncChoice>));
    expect(button().selected, {SyncChoice.skip});

    await tester.tap(find.text('Use Discogs'));
    await tester.pumpAndSettle();
    expect(button().selected, {SyncChoice.takeRemote});
  });

  testWidgets('empty preview says everything is in sync', (tester) async {
    await _pump(
      tester,
      const SyncPreviewReady(SyncPreview(collection: [], wishlist: [])),
    );
    expect(find.text('Everything is in sync.'), findsOneWidget);
  });

  testWidgets('offline shows the local state and blocks syncing', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await AppRepositories(db).collection.add(
      CollectionItem(
        id: 'a',
        discogsReleaseId: 1,
        artist: 'A',
        title: 'T',
        mediaCondition: RecordCondition.notSet,
        sleeveCondition: RecordCondition.notSet,
        tags: const [],
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      ),
    );
    await tester.pumpWidget(
      AppRepositoriesScope(
        repositories: AppRepositories(db),
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,

          home: SyncPreviewScreen(
            fetchUseCase: _Fetch(const SyncPreviewOffline()),
          ),
        ),
      ),
    );
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    expect(find.textContaining("You're offline"), findsOneWidget);
    expect(find.text('Collection items not yet on Discogs: 1'), findsOneWidget);
    expect(find.byType(SegmentedButton<SyncChoice>), findsNothing);
  });

  testWidgets('no linked account points to Settings', (tester) async {
    await _pump(tester, const SyncPreviewNoToken());
    expect(find.textContaining('Link your Discogs account'), findsOneWidget);
  });

  testWidgets('Sync sends the choices, reports and reloads', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final apply = _Apply();
    await tester.pumpWidget(
      AppRepositoriesScope(
        repositories: AppRepositories(db),
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,

          home: SyncPreviewScreen(
            fetchUseCase: _Fetch(
              const SyncPreviewReady(
                SyncPreview(collection: [_conflict, _remoteNew], wishlist: []),
              ),
            ),
            applyUseCase: apply,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    // The conflict defaults to Skip, so only the remote-new record counts.
    expect(find.text('Sync 1 change'), findsOneWidget);

    await tester.tap(find.text('Keep mine'));
    await tester.pumpAndSettle();
    expect(find.text('Sync 2 changes'), findsOneWidget);

    await tester.tap(find.text('Sync 2 changes'));
    await tester.pumpAndSettle();
    expect(apply.choices, {_conflict: SyncChoice.keepLocal});
    expect(find.text('Synced 2.'), findsOneWidget);
  });
}
