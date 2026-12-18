import 'package:material_ui/material_ui.dart';

import '../../app/app_repositories.dart';
import '../../application/use_cases/build_collection_import_preview_use_case.dart';
import '../../application/use_cases/build_wishlist_import_preview_use_case.dart';
import '../../application/use_cases/execute_collection_import_use_case.dart';
import '../../application/use_cases/execute_wishlist_import_use_case.dart';
import '../../application/use_cases/fetch_collection_import_preview_use_case.dart';
import '../../application/use_cases/fetch_wishlist_import_preview_use_case.dart';
import '../../domain/models/collection_import_preview.dart';
import '../../domain/models/discogs_import_preview.dart';
import '../../domain/models/wishlist_import_preview.dart';
import '../../shared/import_notifier.dart';
import '../../app/localization_delegates.dart';
import '../../l10n/app_localizations.dart';

const _kWideBreakpoint = 700.0;

// ---------------------------------------------------------------------------
// Entry points: collection and wishlist share one screen (US-130)
// ---------------------------------------------------------------------------

class CollectionImportPreviewScreen extends StatelessWidget {
  const CollectionImportPreviewScreen({
    super.key,
    this.useCase,
    this.executeUseCase,
  });

  final FetchCollectionImportPreviewUseCase? useCase;
  final ExecuteCollectionImportUseCase? executeUseCase;

  @override
  Widget build(BuildContext context) {
    var fetch = useCase;
    var execute = executeUseCase;
    if (fetch == null) {
      final repos = AppRepositoriesScope.of(context);
      fetch = FetchCollectionImportPreviewUseCase(
        previewBuilder: BuildCollectionImportPreviewUseCase(
          repos.collection,
          deletionRepository: repos.pendingDeletion,
        ),
      );
      execute = ExecuteCollectionImportUseCase(
        collectionRepository: repos.collection,
        jobRepository: repos.importExportJob,
        rowResultRepository: repos.importExportRowResult,
        transactionRunner: repos.transactionRunner,
      );
    }
    return _DiscogsImportPreviewScreen<CollectionImportPreview>(
      title: context.l10n.importFromDiscogs,
      copy: (
        noun: context.l10n.nounCollection,
        discogsNoun: context.l10n.nounCollection,
        previewHeading: context.l10n.collectionPreview,
      ),
      loadPreview: () async => switch (await fetch!.execute()) {
        FetchPreviewReady(:final preview) => _Loaded(preview),
        FetchPreviewNoToken() => const _NoToken(),
        FetchPreviewRateLimitExhausted() => const _RateLimited(),
        FetchPreviewNetworkError() => const _NetworkError(),
        FetchPreviewError() => const _Error(),
      },
      import: execute == null
          ? null
          : (p, onProgress) async {
              switch (await execute!.execute(p, onProgress: onProgress)) {
                case final ExecuteImportCompleted done:
                  collectionImportNotifier.value++;
                  return _ImportDone(done);
                case ExecuteImportFailed(:final safeMessage):
                  return _Failed(safeMessage);
              }
            },
    );
  }
}

class WishlistImportPreviewScreen extends StatelessWidget {
  const WishlistImportPreviewScreen({
    super.key,
    this.useCase,
    this.executeUseCase,
  });

  final FetchWishlistImportPreviewUseCase? useCase;
  final ExecuteWishlistImportUseCase? executeUseCase;

  @override
  Widget build(BuildContext context) {
    var fetch = useCase;
    var execute = executeUseCase;
    if (fetch == null) {
      final repos = AppRepositoriesScope.of(context);
      fetch = FetchWishlistImportPreviewUseCase(
        previewBuilder: BuildWishlistImportPreviewUseCase(
          repos.wishlist,
          deletionRepository: repos.pendingDeletion,
        ),
      );
      execute = ExecuteWishlistImportUseCase(
        wishlistRepository: repos.wishlist,
        jobRepository: repos.importExportJob,
        rowResultRepository: repos.importExportRowResult,
        transactionRunner: repos.transactionRunner,
      );
    }
    return _DiscogsImportPreviewScreen<WishlistImportPreview>(
      title: context.l10n.ieImportWishlistDiscogs,
      copy: (
        noun: context.l10n.nounWishlist,
        discogsNoun: 'wantlist',
        previewHeading: context.l10n.wishlistPreview,
      ),
      loadPreview: () async => switch (await fetch!.execute()) {
        FetchWishlistPreviewReady(:final preview) => _Loaded(preview),
        FetchWishlistPreviewNoToken() => const _NoToken(),
        FetchWishlistPreviewRateLimitExhausted() => const _RateLimited(),
        FetchWishlistPreviewNetworkError() => const _NetworkError(),
        FetchWishlistPreviewError() => const _Error(),
      },
      import: execute == null
          ? null
          : (p, onProgress) async {
              switch (await execute!.execute(p, onProgress: onProgress)) {
                case final ExecuteWishlistImportCompleted done:
                  wishlistImportNotifier.value++;
                  return _ImportDone(done);
                case ExecuteWishlistImportFailed(:final safeMessage):
                  return _Failed(safeMessage);
              }
            },
    );
  }
}

// ---------------------------------------------------------------------------
// State machine
// ---------------------------------------------------------------------------

/// Copy that differs between collection and wishlist.
typedef _Copy = ({String noun, String discogsNoun, String previewHeading});

sealed class _PreviewState {
  const _PreviewState();
}

class _Loading extends _PreviewState {
  const _Loading();
}

class _Loaded extends _PreviewState {
  const _Loaded(this.preview);
  final DiscogsImportPreview preview;
}

class _NoToken extends _PreviewState {
  const _NoToken();
}

class _RateLimited extends _PreviewState {
  const _RateLimited();
}

class _NetworkError extends _PreviewState {
  const _NetworkError();
}

class _Error extends _PreviewState {
  const _Error();
}

class _Importing extends _PreviewState {
  const _Importing({this.current = 0, this.total = 0, this.currentItem = ''});
  final int current;
  final int total;
  final String currentItem;
}

class _ImportDone extends _PreviewState {
  const _ImportDone(this.result);
  final DiscogsImportDone result;
}

/// Transient: import failed; the screen returns to [_Loaded] with a snackbar.
class _Failed extends _PreviewState {
  const _Failed(this.safeMessage);
  final String safeMessage;
}

// ---------------------------------------------------------------------------
// Shared screen
// ---------------------------------------------------------------------------

typedef _OnProgress = void Function(int current, int total, String item);

class _DiscogsImportPreviewScreen<P extends DiscogsImportPreview>
    extends StatefulWidget {
  const _DiscogsImportPreviewScreen({
    super.key,
    required this.title,
    required this.copy,
    required this.loadPreview,
    this.import,
  });

  final String title;
  final _Copy copy;

  /// Resolves to [_Loaded] or one of the error states.
  final Future<_PreviewState> Function() loadPreview;

  /// Resolves to [_ImportDone] or [_Failed]. Null disables confirm.
  final Future<_PreviewState> Function(P preview, _OnProgress onProgress)?
  import;

  @override
  State<_DiscogsImportPreviewScreen<P>> createState() =>
      _DiscogsImportPreviewScreenState<P>();
}

class _DiscogsImportPreviewScreenState<P extends DiscogsImportPreview>
    extends State<_DiscogsImportPreviewScreen<P>> {
  _PreviewState _state = const _Loading();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _state = const _Loading());
    final next = await widget.loadPreview();
    if (!mounted) return;
    setState(() => _state = next);
  }

  Future<void> _executeImport(P preview) async {
    final import = widget.import;
    if (import == null) return;
    setState(() => _state = const _Importing());
    final next = await import(preview, (current, total, item) {
      if (!mounted) return;
      setState(
        () => _state = _Importing(
          current: current,
          total: total,
          currentItem: item,
        ),
      );
    });
    if (!mounted) return;
    if (next is _Failed) {
      setState(() => _state = _Loaded(preview));
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(next.safeMessage)));
    } else {
      setState(() => _state = next);
    }
  }

  @override
  Widget build(BuildContext context) {
    final copy = widget.copy;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: switch (_state) {
        _Loading() ||
        _Failed() => const Center(child: CircularProgressIndicator()),
        _Loaded(:final preview) => _PreviewBody(
          copy: copy,
          preview: preview,
          onRetry: _load,
          onConfirm: widget.import != null
              ? () => _executeImport(preview as P)
              : null,
        ),
        _NoToken() => _NoTokenState(copy: copy),
        _RateLimited() => _RetriableErrorState(
          message: context.l10n.importRateLimited,
          onRetry: _load,
        ),
        _NetworkError() => _RetriableErrorState(
          message: context.l10n.importNoInternet,
          onRetry: _load,
        ),
        _Error() => _RetriableErrorState(
          message: context.l10n.somethingWentWrongConnection,
          onRetry: _load,
        ),
        _Importing(:final current, :final total, :final currentItem) =>
          _ImportingBody(
            copy: copy,
            current: current,
            total: total,
            currentItem: currentItem,
          ),
        _ImportDone(:final result) => _ImportSummaryBody(
          copy: copy,
          result: result,
          onDone: () => Navigator.of(context).pop(),
        ),
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Preview body
// ---------------------------------------------------------------------------

class _PreviewBody extends StatelessWidget {
  const _PreviewBody({
    required this.copy,
    required this.preview,
    required this.onRetry,
    this.onConfirm,
  });

  final _Copy copy;
  final DiscogsImportPreview preview;
  final VoidCallback onRetry;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= _kWideBreakpoint;
        final hasWarnings =
            preview.duplicateCount > 0 ||
            preview.invalidCount > 0 ||
            preview.conflictCount > 0;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: isWide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _SummaryCard(copy: copy, preview: preview),
                          ),
                          if (hasWarnings) ...[
                            const SizedBox(width: 16),
                            Expanded(
                              child: _WarningCard(copy: copy, preview: preview),
                            ),
                          ],
                        ],
                      )
                    : Column(
                        children: [
                          _SummaryCard(copy: copy, preview: preview),
                          if (hasWarnings) ...[
                            const SizedBox(height: 12),
                            _WarningCard(copy: copy, preview: preview),
                          ],
                        ],
                      ),
              ),
            ),
            _ConfirmBar(
              newCount: preview.newCount,
              duplicateCount: preview.duplicateCount,
              onConfirm: onConfirm,
            ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Summary card
// ---------------------------------------------------------------------------

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.copy, required this.preview});

  final _Copy copy;

  final DiscogsImportPreview preview;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(copy.previewHeading, style: theme.textTheme.titleMedium),
            const SizedBox(height: 16),
            _CountRow(
              label: context.l10n.importTotalFound,
              value: '${preview.totalCount}',
            ),
            const SizedBox(height: 10),
            _CountRow(
              label: context.l10n.importNewItems,
              value: '${preview.newCount}',
              color: preview.newCount > 0 ? theme.colorScheme.primary : null,
            ),
            const SizedBox(height: 10),
            _CountRow(
              label: context.l10n.importAlreadyLinked,
              value: '${preview.duplicateCount}',
            ),
            const SizedBox(height: 10),
            _CountRow(
              label: context.l10n.importCannotImport,
              value: '${preview.invalidCount}',
              color: preview.invalidCount > 0 ? theme.colorScheme.error : null,
            ),
            if (preview.conflictCount > 0) ...[
              const SizedBox(height: 10),
              _CountRow(
                label: context.l10n.importPendingRemovalLabel,
                value: '${preview.conflictCount}',
                color: theme.colorScheme.tertiary,
              ),
            ],
            if (preview.totalCount == 0) ...[
              const SizedBox(height: 12),
              Text(
                context.l10n.discogsListEmpty(copy.discogsNoun),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CountRow extends StatelessWidget {
  const _CountRow({required this.label, required this.value, this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: theme.textTheme.bodyMedium),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Warning card
// ---------------------------------------------------------------------------

class _WarningCard extends StatelessWidget {
  const _WarningCard({required this.copy, required this.preview});

  final _Copy copy;

  final DiscogsImportPreview preview;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final messages = <String>[];
    if (preview.duplicateCount > 0) {
      final n = preview.duplicateCount;
      messages.add(context.l10n.importWillLink(n, copy.noun));
    }
    if (preview.invalidCount > 0) {
      final n = preview.invalidCount;
      messages.add(context.l10n.importInvalid(n));
    }
    if (preview.conflictCount > 0) {
      final n = preview.conflictCount;
      messages.add(context.l10n.importPendingRemoval(n));
    }

    return Card(
      margin: EdgeInsets.zero,
      color: theme.colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.info_outline,
                  size: 16,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Text(
                  context.l10n.detailNotes,
                  style: theme.textTheme.labelMedium,
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (final msg in messages) ...[
              Text(msg, style: theme.textTheme.bodySmall),
              const SizedBox(height: 2),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Confirm bar
// ---------------------------------------------------------------------------

class _ConfirmBar extends StatelessWidget {
  const _ConfirmBar({
    required this.newCount,
    required this.duplicateCount,
    this.onConfirm,
  });

  final int newCount;
  final int duplicateCount;
  final VoidCallback? onConfirm;

  String _label(AppLocalizations l10n) {
    if (newCount > 0 && duplicateCount > 0) {
      return l10n.importAndLink(
        l10n.recordCount(newCount),
        l10n.existingItemCount(duplicateCount),
      );
    }
    if (newCount > 0) return l10n.importRecords(newCount);
    if (duplicateCount > 0) return l10n.linkExisting(duplicateCount);
    return l10n.nothingToImport;
  }

  @override
  Widget build(BuildContext context) {
    final canAct = newCount > 0 || duplicateCount > 0;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        child: FilledButton(
          onPressed: canAct ? onConfirm : null,
          child: Text(_label(context.l10n)),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Importing body
// ---------------------------------------------------------------------------

class _ImportingBody extends StatelessWidget {
  const _ImportingBody({
    required this.copy,
    this.current = 0,
    this.total = 0,
    this.currentItem = '',
  });

  final _Copy copy;
  final int current;
  final int total;
  final String currentItem;

  @override
  Widget build(BuildContext context) {
    final hasProgress = total > 0;
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (hasProgress)
              LinearProgressIndicator(value: current / total)
            else
              const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              hasProgress
                  ? context.l10n.importingItem(current, total)
                  : context.l10n.savingYour(copy.noun),
              style: theme.textTheme.bodyMedium,
            ),
            if (hasProgress && currentItem.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                currentItem,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Import summary body
// ---------------------------------------------------------------------------

class _ImportSummaryBody extends StatelessWidget {
  const _ImportSummaryBody({
    required this.copy,
    required this.result,
    required this.onDone,
  });

  final _Copy copy;

  final DiscogsImportDone result;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 16),
                Icon(
                  Icons.check_circle_outline,
                  size: 64,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  context.l10n.importComplete,
                  style: theme.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _CountRow(
                          label: context.l10n.addedTo(copy.noun),
                          value: '${result.imported}',
                          color: result.imported > 0
                              ? theme.colorScheme.primary
                              : null,
                        ),
                        if (result.linked > 0) ...[
                          const SizedBox(height: 10),
                          _CountRow(
                            label: context.l10n.importLinkedToDiscogs,
                            value: '${result.linked}',
                            color: theme.colorScheme.primary,
                          ),
                        ],
                        if (result.skipped > 0) ...[
                          const SizedBox(height: 10),
                          _CountRow(
                            label: context.l10n.countSkipped,
                            value: '${result.skipped}',
                          ),
                        ],
                        if (result.failed > 0) ...[
                          const SizedBox(height: 10),
                          _CountRow(
                            label: context.l10n.countFailed,
                            value: '${result.failed}',
                            color: theme.colorScheme.error,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: FilledButton(
              onPressed: onDone,
              child: Text(context.l10n.actionDone),
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Error / empty states
// ---------------------------------------------------------------------------

class _NoTokenState extends StatelessWidget {
  const _NoTokenState({required this.copy});

  final _Copy copy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.link_off,
                size: 48,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: 16),
              Text(
                context.l10n.noDiscogsAccount,
                style: theme.textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                context.l10n.connectToImport(copy.noun),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RetriableErrorState extends StatelessWidget {
  const _RetriableErrorState({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error_outline,
                size: 48,
                color: theme.colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: onRetry,
                child: Text(context.l10n.actionTryAgain),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
