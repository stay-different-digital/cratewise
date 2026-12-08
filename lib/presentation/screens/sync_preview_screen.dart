import 'package:material_ui/material_ui.dart';

import '../../app/app_repositories.dart';
import '../../application/use_cases/apply_sync_changes_use_case.dart';
import '../../application/use_cases/fetch_sync_preview_use_case.dart';
import '../../domain/models/pending_discogs_deletion.dart';
import '../../domain/models/sync_preview.dart';
import '../../domain/models/sync_status.dart';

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
      ApplySyncNoToken() => 'Link your Discogs account in Settings to sync.',
      ApplySyncDone(:final applied, :final failed, :final stoppedEarly) => [
        'Synced $applied.',
        if (failed > 0) '$failed failed.',
        if (stoppedEarly) 'Stopped early; try again to finish.',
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
      appBar: AppBar(title: const Text('Review sync changes')),
      body: SafeArea(top: false, child: _body(context)),
      bottomNavigationBar: switch (_result) {
        SyncPreviewReady(:final preview) when !preview.isEmpty => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: switch (_progress) {
              (final i, final n) => Text(
                'Syncing $i of $n…',
                textAlign: TextAlign.center,
              ),
              null => FilledButton(
                onPressed: _toApply(preview) == 0
                    ? null
                    : () => _apply(preview),
                child: Text('Sync ${_toApply(preview)} changes'),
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
      SyncPreviewNoToken() => const _Message(
        'Link your Discogs account in Settings to sync.',
      ),
      SyncPreviewOffline() => _OfflineBody(status: _local),
      SyncPreviewRateLimited() => const _Message(
        'Discogs is busy right now. Please try again in a few minutes.',
      ),
      SyncPreviewFailed() => const _Message(
        'Could not load your Discogs lists. Please try again later.',
      ),
      SyncPreviewReady(:final preview) when preview.isEmpty => const _Message(
        'Everything is in sync.',
      ),
      SyncPreviewReady(:final preview) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ..._section(context, 'Collection', preview.collection),
          ..._section(context, 'Wishlist', preview.wishlist),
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
          for (final e in counts.entries) '${e.value} ${_kindLabel(e.key)}',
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

String _kindLabel(SyncChangeKind k) => switch (k) {
  SyncChangeKind.localNew => 'new here',
  SyncChangeKind.remoteNew => 'new on Discogs',
  SyncChangeKind.localChanged => 'changed here',
  SyncChangeKind.remoteChanged => 'changed on Discogs',
  SyncChangeKind.pendingDeletion => 'awaiting removal on Discogs',
  SyncChangeKind.duplicate => 'to link',
  SyncChangeKind.conflict => 'conflicts',
  SyncChangeKind.unsupported => 'not supported',
};

String _describe(SyncChange c) => switch (c.kind) {
  SyncChangeKind.localNew => 'Only in Cratewise. Will be added to Discogs.',
  SyncChangeKind.remoteNew => 'Only on Discogs. Will be added here.',
  SyncChangeKind.localChanged => 'Changed here. Will be sent to Discogs.',
  SyncChangeKind.remoteChanged => 'Changed on Discogs. Will be updated here.',
  SyncChangeKind.pendingDeletion =>
    'You deleted this here. Remove it from Discogs too?',
  SyncChangeKind.duplicate =>
    c.needsChoice
        ? 'Also on Discogs, with different details. Which version is right?'
        : 'Also on Discogs. Will be linked.',
  SyncChangeKind.conflict => switch (c.reason) {
    SyncConflictReason.bothChanged => 'Changed here and on Discogs.',
    SyncConflictReason.removedOnDiscogs => 'No longer on Discogs.',
    _ => 'Different here and on Discogs.',
  },
  SyncChangeKind.unsupported =>
    'Discogs has a value Cratewise cannot store. Skipped.',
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
    final details = <String>[
      _describe(c),
      if (c.local != null && c.remote != null && c.local != c.remote) ...[
        'Here: ${_fields(c.local!.media, c.local!.sleeve, c.local!.notes)}',
        'Discogs: ${_fields(c.remote!.media, c.remote!.sleeve, c.remote!.notes)}',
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
                          ? 'Remove'
                          : 'Keep mine',
                    ),
                  ),
                  if (c.kind != SyncChangeKind.pendingDeletion)
                    const ButtonSegment(
                      value: SyncChoice.takeRemote,
                      label: Text('Use Discogs'),
                    ),
                  const ButtonSegment(
                    value: SyncChoice.skip,
                    label: Text('Skip'),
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

  static String _fields(String media, String sleeve, String notes) {
    final parts = [
      if (media.isNotEmpty) 'media $media',
      if (sleeve.isNotEmpty) 'sleeve $sleeve',
      if (notes.isNotEmpty) '"$notes"',
    ];
    return parts.isEmpty ? '(empty)' : parts.join(', ');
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
        const Text(
          "You're offline. Syncing with Discogs needs a connection; "
          'nothing was changed.',
        ),
        if (s != null) ...[
          const SizedBox(height: 16),
          Text(
            'Last known local state',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text('Collection items not yet on Discogs: ${s.unsentCollection}'),
          Text('Wishlist items not yet on Discogs: ${s.unsentWishlist}'),
          Text('Removals waiting for Discogs: ${s.removals}'),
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
