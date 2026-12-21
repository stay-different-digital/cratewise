import 'package:material_ui/material_ui.dart';

import '../../app/app_repositories.dart';
import '../../application/use_cases/apply_sync_changes_use_case.dart';
import '../../application/use_cases/fetch_sync_preview_use_case.dart';
import '../../domain/models/pending_discogs_deletion.dart';
import '../../domain/models/sync_preview.dart';
import '../../domain/models/sync_status.dart';
import '../../app/localization_delegates.dart';
import '../../l10n/app_localizations.dart';

/// US-119: "Review sync changes". Shows what a two-way sync between the
/// local lists and Discogs would do, and lets the user pick a direction for
/// every record that needs one. Opening this screen never writes anything.
class SyncPreviewScreen extends StatefulWidget {
  const SyncPreviewScreen({super.key, this.fetchUseCase, this.applyUseCase});

  /// Injected only for testing.
  final FetchSyncPreviewUseCase? fetchUseCase;
  final ApplySyncChangesUseCase? applyUseCase;

  @override
  State<SyncPreviewScreen> createState() => _SyncPreviewScreenState();
}

/// Local state shown when Discogs can't be reached.
typedef _LocalStatus = ({
  int unsentCollection,
  int unsentWishlist,
  int removals,
});

class _SyncPreviewScreenState extends State<SyncPreviewScreen> {
  FetchSyncPreviewResult? _result;
  _LocalStatus? _local;

  /// The user's choice per change; missing means [SyncChange.defaultChoice].
  final _choices = <SyncChange, SyncChoice>{};

  /// Progress while syncing; null when idle.
  (int, int)? _progress;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_result == null) _load();
  }

  FetchSyncPreviewUseCase _useCase() {
    if (widget.fetchUseCase case final injected?) return injected;
    final repos = AppRepositoriesScope.of(context);
    return FetchSyncPreviewUseCase(
      collection: repos.collection,
      wishlist: repos.wishlist,
      deletions: repos.pendingDeletion,
    );
  }

  ApplySyncChangesUseCase _applyUseCase() {
    if (widget.applyUseCase case final injected?) return injected;
    final repos = AppRepositoriesScope.of(context);
    return ApplySyncChangesUseCase(
      collection: repos.collection,
      wishlist: repos.wishlist,
      deletions: repos.pendingDeletion,
      jobs: repos.importExportJob,
      rows: repos.importExportRowResult,
    );
  }

  int _toApply(SyncPreview p) => [...p.collection, ...p.wishlist]
      .where(
        (c) =>
            c.kind != SyncChangeKind.unsupported &&
            choiceFor(c) != SyncChoice.skip,
      )
      .length;

  Future<void> _apply(SyncPreview preview) async {
    setState(() => _progress = (0, 0));
    final result = await _applyUseCase().execute(
      preview,
      Map.of(_choices),
      onProgress: (i, n) {
        if (mounted) setState(() => _progress = (i, n));
      },
    );
    if (!mounted) return;
    final message = switch (result) {
      ApplySyncNoToken() => context.l10n.syncNoToken,
      ApplySyncDone(:final applied, :final failed, :final stoppedEarly) => [
        context.l10n.syncDone(applied),
        if (failed > 0) context.l10n.syncFailedCount(failed),
        if (stoppedEarly) context.l10n.syncStoppedEarly,
      ].join(' '),
    };
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
    setState(() {
      _progress = null;
      _result = null;
    });
    await _load();
  }

  Future<void> _load() async {
    final result = await _useCase().execute();
    _LocalStatus? local;
    if (result is SyncPreviewOffline && mounted) local = await _localStatus();
    if (!mounted) return;
    setState(() {
      _result = result;
      _local = local;
      _choices.clear();
    });
  }

  Future<_LocalStatus> _localStatus() async {
    final repos = AppRepositoriesScope.of(context);
    final collection = await repos.collection.getAll();
    final wishlist = await repos.wishlist.getAll();
    final removals = [
      ...await repos.pendingDeletion.getByType(DeletionEntityType.collection),
      ...await repos.pendingDeletion.getByType(DeletionEntityType.wishlist),
    ];
    return (
      unsentCollection: collection
          .where((i) => i.syncStatus != SyncStatus.synced)
          .length,
      unsentWishlist: wishlist
          .where((i) => i.syncStatus != SyncStatus.synced)
          .length,
      removals: removals.length,
    );
  }

  SyncChoice choiceFor(SyncChange c) => _choices[c] ?? c.defaultChoice;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.syncReviewTitle)),
      body: SafeArea(top: false, child: _body(context)),
      bottomNavigationBar: switch (_result) {
        SyncPreviewReady(:final preview) when !preview.isEmpty => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: switch (_progress) {
              (final i, final n) => Text(
                context.l10n.syncingXofY(i, n),
                textAlign: TextAlign.center,
              ),
              null => FilledButton(
                onPressed: _toApply(preview) == 0
                    ? null
                    : () => _apply(preview),
                child: Text(context.l10n.syncNChanges(_toApply(preview))),
              ),
            },
          ),
        ),
        _ => null,
      },
    );
  }

  Widget _body(BuildContext context) {
    return switch (_result) {
      null => const Center(child: CircularProgressIndicator()),
      SyncPreviewNoToken() => _Message(context.l10n.syncNoToken),
      SyncPreviewOffline() => _OfflineBody(status: _local),
      SyncPreviewRateLimited() => _Message(context.l10n.syncRateLimited),
      SyncPreviewFailed() => _Message(context.l10n.syncLoadFailed),
      SyncPreviewReady(:final preview) when preview.isEmpty => _Message(
        context.l10n.syncAllInSync,
      ),
      SyncPreviewReady(:final preview) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ..._section(context, context.l10n.navCollection, preview.collection),
          ..._section(context, context.l10n.navWishlist, preview.wishlist),
        ],
      ),
    };
  }

  List<Widget> _section(
    BuildContext context,
    String title,
    List<SyncChange> changes,
  ) {
    if (changes.isEmpty) return const [];
    final counts = <SyncChangeKind, int>{};
    for (final c in changes) {
      counts[c.kind] = (counts[c.kind] ?? 0) + 1;
    }
    return [
      Text(title, style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 4),
      Text(
        [
          for (final e in counts.entries)
            '${e.value} ${_kindLabel(context.l10n, e.key)}',
        ].join(' · '),
        style: Theme.of(context).textTheme.bodySmall,
      ),
      const SizedBox(height: 8),
      for (final c in changes)
        _ChangeTile(
          change: c,
          choice: choiceFor(c),
          onChoice: (v) => setState(() => _choices[c] = v),
        ),
      const SizedBox(height: 16),
    ];
  }
}

String _kindLabel(AppLocalizations l10n, SyncChangeKind k) => switch (k) {
  SyncChangeKind.localNew => l10n.syncKindLocalNew,
  SyncChangeKind.remoteNew => l10n.syncKindRemoteNew,
  SyncChangeKind.localChanged => l10n.syncKindLocalChanged,
  SyncChangeKind.remoteChanged => l10n.syncKindRemoteChanged,
  SyncChangeKind.pendingDeletion => l10n.syncKindPendingDeletion,
  SyncChangeKind.duplicate => l10n.syncKindDuplicate,
  SyncChangeKind.conflict => l10n.syncKindConflict,
  SyncChangeKind.unsupported => l10n.syncKindUnsupported,
};

String _describe(AppLocalizations l10n, SyncChange c) => switch (c.kind) {
  SyncChangeKind.localNew => l10n.syncDescLocalNew,
  SyncChangeKind.remoteNew => l10n.syncDescRemoteNew,
  SyncChangeKind.localChanged => l10n.syncDescLocalChanged,
  SyncChangeKind.remoteChanged => l10n.syncDescRemoteChanged,
  SyncChangeKind.pendingDeletion => l10n.syncDescPendingDeletion,
  SyncChangeKind.duplicate =>
    c.needsChoice ? l10n.syncDescDuplicateChoice : l10n.syncDescDuplicate,
  SyncChangeKind.conflict => switch (c.reason) {
    SyncConflictReason.bothChanged => l10n.syncDescBothChanged,
    SyncConflictReason.removedOnDiscogs => l10n.syncDescRemovedOnDiscogs,
    _ => l10n.syncDescDifferent,
  },
  SyncChangeKind.unsupported => l10n.syncDescUnsupported,
};

class _ChangeTile extends StatelessWidget {
  const _ChangeTile({
    required this.change,
    required this.choice,
    required this.onChoice,
  });

  final SyncChange change;
  final SyncChoice choice;
  final ValueChanged<SyncChoice> onChoice;

  @override
  Widget build(BuildContext context) {
    final c = change;
    final l10n = context.l10n;
    final details = <String>[
      _describe(l10n, c),
      if (c.local != null && c.remote != null && c.local != c.remote) ...[
        l10n.syncHere(
          _fields(l10n, c.local!.media, c.local!.sleeve, c.local!.notes),
        ),
        l10n.syncDiscogsSide(
          _fields(l10n, c.remote!.media, c.remote!.sleeve, c.remote!.notes),
        ),
      ],
    ];
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${c.artist} – ${c.title}',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 4),
            Text(details.join('\n')),
            if (c.needsChoice) ...[
              const SizedBox(height: 8),
              SegmentedButton<SyncChoice>(
                segments: [
                  ButtonSegment(
                    value: SyncChoice.keepLocal,
                    label: Text(
                      c.kind == SyncChangeKind.pendingDeletion
                          ? l10n.actionRemove
                          : l10n.syncKeepMine,
                    ),
                  ),
                  if (c.kind != SyncChangeKind.pendingDeletion)
                    ButtonSegment(
                      value: SyncChoice.takeRemote,
                      label: Text(l10n.syncUseDiscogs),
                    ),
                  ButtonSegment(
                    value: SyncChoice.skip,
                    label: Text(l10n.syncSkip),
                  ),
                ],
                selected: {choice},
                onSelectionChanged: (s) => onChoice(s.single),
              ),
            ],
          ],
        ),
      ),
    );
  }

  static String _fields(
    AppLocalizations l10n,
    String media,
    String sleeve,
    String notes,
  ) {
    final parts = [
      if (media.isNotEmpty) '${l10n.detailMedia} $media',
      if (sleeve.isNotEmpty) '${l10n.detailSleeve} $sleeve',
      if (notes.isNotEmpty) '"$notes"',
    ];
    return parts.isEmpty ? l10n.syncEmpty : parts.join(', ');
  }
}

class _OfflineBody extends StatelessWidget {
  const _OfflineBody({required this.status});

  final _LocalStatus? status;

  @override
  Widget build(BuildContext context) {
    final s = status;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(context.l10n.syncOffline),
        if (s != null) ...[
          const SizedBox(height: 16),
          Text(
            context.l10n.syncLastKnown,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(context.l10n.syncUnsentCollection(s.unsentCollection)),
          Text(context.l10n.syncUnsentWishlist(s.unsentWishlist)),
          Text(context.l10n.syncRemovalsWaiting(s.removals)),
        ],
      ],
    );
  }
}

class _Message extends StatelessWidget {
  const _Message(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Text(text, textAlign: TextAlign.center),
    ),
  );
}
