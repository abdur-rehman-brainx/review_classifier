import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:review_classifier/core/providers/app_providers.dart';
import 'package:review_classifier/core/utils/aggregation_utils.dart';
import 'package:review_classifier/core/widgets/theme_group_tile.dart';
import 'package:review_classifier/models/review_category.dart';

class PositiveFeedbackScreen extends ConsumerWidget {
  const PositiveFeedbackScreen({super.key, this.themeFilter});

  final String? themeFilter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(activeSessionProvider).valueOrNull;
    if (session == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Positive Feedback')),
        body: const Center(child: Text('No session data')),
      );
    }

    var groups = AggregationUtils.buildThemeGroups(
      session.reviews,
      ReviewCategory.positiveReview,
      sortBySeverity: false,
    );

    if (themeFilter != null && themeFilter!.isNotEmpty) {
      groups = groups
          .where(
            (g) =>
                AggregationUtils.normalizeTheme(g.theme) ==
                AggregationUtils.normalizeTheme(themeFilter!),
          )
          .toList();
    }

    final byId = {for (final r in session.reviews) r.clientReviewId: r};

    return Scaffold(
      appBar: AppBar(title: const Text('Positive Feedback')),
      body: groups.isEmpty
          ? const Center(child: Text('No positive reviews'))
          : ListView.builder(
              itemCount: groups.length,
              itemBuilder: (_, i) => ThemeGroupTile(
                group: groups[i],
                reviewsById: byId,
                initiallyExpanded: themeFilter != null && groups.length == 1,
              ),
            ),
    );
  }
}
