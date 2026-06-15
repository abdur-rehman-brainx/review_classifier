import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:review_classifier/core/providers/app_providers.dart';

class InsightsScreen extends ConsumerWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionAsync = ref.watch(activeSessionProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('AI Insights')),
      body: sessionAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (session) {
          if (session == null || session.insights == null) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Complete an analysis to generate executive insights.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final insights = session.insights!;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (insights.topCriticalIssue != null) ...[
                _InsightCard(
                  title: 'Top Critical Issue',
                  body: insights.topCriticalIssue!,
                  icon: Icons.warning_amber,
                ),
                const SizedBox(height: 12),
              ],
              if (insights.topFeatureRequest != null) ...[
                _InsightCard(
                  title: 'Top Feature Request',
                  body: insights.topFeatureRequest!,
                  icon: Icons.lightbulb_outline,
                ),
                const SizedBox(height: 12),
              ],
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Overall Sentiment',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      _SentimentRow(
                        label: 'Negative',
                        value: insights.sentimentPercentages.negative,
                        color: Theme.of(context).colorScheme.error,
                      ),
                      _SentimentRow(
                        label: 'Neutral',
                        value: insights.sentimentPercentages.neutral,
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      _SentimentRow(
                        label: 'Positive',
                        value: insights.sentimentPercentages.positive,
                        color: Colors.green,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Executive Summary', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(insights.executiveSummary),
              const SizedBox(height: 24),
              Text('Recommendations', style: Theme.of(context).textTheme.titleLarge),
              ...insights.recommendations.map(
                (r) => Card(
                  margin: const EdgeInsets.only(top: 8),
                  child: ListTile(
                    title: Text(r.title),
                    subtitle: Text(r.description),
                    trailing: Chip(label: Text(r.priority)),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.title,
    required this.body,
    required this.icon,
  });

  final String title;
  final String body;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 32),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(body),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SentimentRow extends StatelessWidget {
  const _SentimentRow({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 72, child: Text(label)),
          Expanded(
            child: LinearProgressIndicator(
              value: value / 100,
              color: color,
              backgroundColor: color.withValues(alpha: 0.15),
            ),
          ),
          const SizedBox(width: 8),
          Text('${value.toStringAsFixed(1)}%'),
        ],
      ),
    );
  }
}
