import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:review_classifier/core/providers/app_providers.dart';
import 'package:review_classifier/core/theme/app_theme.dart';
import 'package:review_classifier/core/utils/aggregation_utils.dart';
import 'package:review_classifier/core/widgets/stat_card.dart';
import 'package:review_classifier/models/analysis_session.dart';
import 'package:review_classifier/models/review_category.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionAsync = ref.watch(activeSessionProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: sessionAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (session) {
          if (session == null || session.reviews.isEmpty) {
            return _EmptyDashboard(onImport: () => context.go('/import'));
          }
          return _DashboardContent(session: session);
        },
      ),
    );
  }
}

class _EmptyDashboard extends StatelessWidget {
  const _EmptyDashboard({required this.onImport});

  final VoidCallback onImport;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.analytics_outlined, size: 72, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 24),
            Text(
              'No analysis yet',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              'Import app store reviews to classify them with AI and see insights here.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onImport,
              icon: const Icon(Icons.upload_file),
              label: const Text('Import reviews'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({required this.session});

  final AnalysisSession session;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reviews = session.reviews;
    final counts = session.categoryCounts;
    final sentimentCounts = AggregationUtils.sentimentCounts(reviews);
    final topIssues = AggregationUtils.topIssues(reviews);
    final topFeatures = AggregationUtils.topFeatures(reviews);

    return RefreshIndicator(
      onRefresh: () async {},
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '${session.reviewCount} reviews analyzed',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1.6,
            children: [
              StatCard(label: 'Total', value: '${reviews.length}'),
              StatCard(
                label: 'High Priority',
                value: '${counts[ReviewCategory.highPriorityIssue]}',
                color: AppColors.categoryColor(ReviewCategory.highPriorityIssue, scheme),
                onTap: () => context.push('/issues/high'),
              ),
              StatCard(
                label: 'Regular',
                value: '${counts[ReviewCategory.regularPriorityIssue]}',
              ),
              StatCard(
                label: 'Features',
                value: '${counts[ReviewCategory.featureRequest]}',
                color: AppColors.categoryColor(ReviewCategory.featureRequest, scheme),
                onTap: () => context.push('/issues/features'),
              ),
              StatCard(
                label: 'Positive',
                value: '${counts[ReviewCategory.positiveReview]}',
                color: AppColors.categoryColor(ReviewCategory.positiveReview, scheme),
                onTap: () => context.push('/issues/positive'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text('Category distribution', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SizedBox(
            height: 200,
            child: PieChart(
              PieChartData(
                sections: ReviewCategory.values.map((cat) {
                  final count = counts[cat] ?? 0;
                  if (count == 0) return null;
                  return PieChartSectionData(
                    value: count.toDouble(),
                    title: '$count',
                    color: AppColors.categoryColor(cat, scheme),
                    radius: 60,
                  );
                }).whereType<PieChartSectionData>().toList(),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('Sentiment', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SizedBox(
            height: 160,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: (sentimentCounts.values.fold<int>(0, (a, b) => a > b ? a : b) + 1).toDouble(),
                barGroups: ReviewSentiment.values.asMap().entries.map((e) {
                  final count = sentimentCounts[e.value] ?? 0;
                  return BarChartGroupData(
                    x: e.key,
                    barRods: [
                      BarChartRodData(
                        toY: count.toDouble(),
                        color: scheme.primary,
                        width: 24,
                      ),
                    ],
                  );
                }).toList(),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final labels = ['Neg', 'Neu', 'Pos'];
                        final i = value.toInt();
                        if (i < 0 || i >= labels.length) return const SizedBox.shrink();
                        return Text(labels[i], style: const TextStyle(fontSize: 10));
                      },
                    ),
                  ),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: true)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('Top issues', style: Theme.of(context).textTheme.titleMedium),
          ...topIssues.map(
            (g) => ListTile(
              title: Text(g.theme),
              subtitle: Text('${g.count} reviews · severity ${g.maxSeverity}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(
                '/issues/high?theme=${Uri.encodeComponent(g.theme)}',
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Top features', style: Theme.of(context).textTheme.titleMedium),
          ...topFeatures.map(
            (g) => ListTile(
              title: Text(g.theme),
              subtitle: Text('${g.count} requests'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(
                '/issues/features?theme=${Uri.encodeComponent(g.theme)}',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
