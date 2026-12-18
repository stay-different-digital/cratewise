import 'package:material_ui/material_ui.dart';

import '../../app/app_repositories.dart';
import '../../domain/models/collection_stats.dart';
import '../../domain/repositories/cached_release_metadata_repository.dart';
import '../../domain/repositories/collection_repository.dart';
import '../../app/localization_delegates.dart';

class CollectionStatisticsScreen extends StatefulWidget {
  const CollectionStatisticsScreen({
    super.key,
    this.repository,
    this.metadataRepository,
  });

  final CollectionRepository? repository;
  final CachedReleaseMetadataRepository? metadataRepository;

  @override
  State<CollectionStatisticsScreen> createState() =>
      _CollectionStatisticsScreenState();
}

class _CollectionStatisticsScreenState
    extends State<CollectionStatisticsScreen> {
  Future<CollectionStats>? _statsFuture;
  bool _visible = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // US-140: this is a tab. go_router keeps every tab alive in an
    // IndexedStack and disables tickers on hidden ones, so TickerMode turning
    // on means "the tab just became visible" — reload so the numbers reflect
    // collection changes made on other tabs.
    final visible = TickerMode.valuesOf(context).enabled;
    if (visible && !_visible) _statsFuture = _loadStats();
    _visible = visible;
  }

  Future<CollectionStats> _loadStats() async {
    final repo =
        widget.repository ?? AppRepositoriesScope.of(context).collection;
    final metaRepo =
        widget.metadataRepository ??
        AppRepositoriesScope.of(context).cachedRelease;
    final itemsFuture = repo.getAll();
    final metaFuture = metaRepo.getAll();
    return CollectionStats.from(await itemsFuture, metadata: await metaFuture);
  }

  @override
  Widget build(BuildContext context) {
    // No AppBar: like the other tabs, content starts directly under the
    // shell's SafeArea (US-83), and a tab has no back button.
    return FutureBuilder<CollectionStats>(
      future: _statsFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: Text(context.l10n.statsLoadFailed),
            ),
          );
        }
        // On a reload the previous numbers stay visible until the new ones
        // arrive, so revisiting the tab does not flash a spinner.
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        return _StatsBody(stats: snapshot.data!);
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Body
// ---------------------------------------------------------------------------

class _StatsBody extends StatelessWidget {
  const _StatsBody({required this.stats});

  final CollectionStats stats;

  static const _kWideBreakpoint = 700.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) =>
          constraints.maxWidth >= _kWideBreakpoint
          ? _buildWide(context)
          : _buildNarrow(context),
    );
  }

  Widget _buildNarrow(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _OverviewSection(stats: stats),
        const SizedBox(height: 12),
        _DistributionSection(
          title: context.l10n.statsByDecade,
          data: stats.byDecade,
        ),
        const SizedBox(height: 12),
        _DistributionSection(
          title: context.l10n.statsByFormat,
          data: stats.byFormat,
        ),
        const SizedBox(height: 12),
        _DistributionSection(
          title: context.l10n.statsByGenre,
          data: stats.byGenre,
        ),
        const SizedBox(height: 12),
        _DistributionSection(
          title: context.l10n.statsByStyle,
          data: stats.byStyle,
        ),
      ],
    );
  }

  Widget _buildWide(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _OverviewSection(stats: stats),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _DistributionSection(
                  title: context.l10n.statsByDecade,
                  data: stats.byDecade,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _DistributionSection(
                  title: context.l10n.statsByFormat,
                  data: stats.byFormat,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _DistributionSection(
                  title: context.l10n.statsByGenre,
                  data: stats.byGenre,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _DistributionSection(
                  title: context.l10n.statsByStyle,
                  data: stats.byStyle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Overview
// ---------------------------------------------------------------------------

class _OverviewSection extends StatelessWidget {
  const _OverviewSection({required this.stats});

  final CollectionStats stats;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.statsOverview,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _StatChip(
                  key: const Key('stat-total'),
                  label: context.l10n.statsRecords,
                  value: '${stats.totalItems}',
                ),
                _StatChip(
                  key: const Key('stat-artists'),
                  label: context.l10n.statsArtists,
                  value: '${stats.uniqueArtists}',
                ),
                _StatChip(
                  key: const Key('stat-labels'),
                  label: context.l10n.statsLabels,
                  value: '${stats.uniqueLabels}',
                ),
                _StatChip(
                  key: const Key('stat-missing-cover'),
                  label: context.l10n.filterNoCover,
                  value: '${stats.missingCover}',
                ),
                _StatChip(
                  key: const Key('stat-missing-year'),
                  label: context.l10n.statsNoYear,
                  value: '${stats.missingYear}',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Distribution
// ---------------------------------------------------------------------------

class _DistributionSection extends StatelessWidget {
  const _DistributionSection({required this.title, required this.data});

  final String title;
  final Map<String, int> data;

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox.shrink();
    final maxCount = data.values.reduce((a, b) => a > b ? a : b);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            for (final entry in data.entries)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _DistributionRow(
                  label: entry.key,
                  count: entry.value,
                  maxCount: maxCount,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DistributionRow extends StatelessWidget {
  const _DistributionRow({
    required this.label,
    required this.count,
    required this.maxCount,
  });

  final String label;
  final int count;
  final int maxCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        SizedBox(
          width: 72,
          child: Text(
            label,
            style: theme.textTheme.bodySmall,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: LinearProgressIndicator(
            value: count / maxCount,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 32,
          child: Text(
            '$count',
            style: theme.textTheme.bodySmall,
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}
