import 'package:flutter/material.dart';
import 'package:review_classifier/core/theme/app_theme.dart';
import 'package:review_classifier/models/classified_review.dart';
import 'package:review_classifier/models/theme_group.dart';
import 'package:review_classifier/core/widgets/review_card.dart';

class ThemeGroupTile extends StatelessWidget {
  const ThemeGroupTile({
    super.key,
    required this.group,
    required this.reviewsById,
    this.initiallyExpanded = false,
  });

  final ThemeGroup group;
  final Map<String, ClassifiedReview> reviewsById;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final groupReviews = group.reviewIds
        .map((id) => reviewsById[id])
        .whereType<ClassifiedReview>()
        .toList();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        title: Text(
          group.theme,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${group.count} reviews · max severity ${group.maxSeverity} · '
          'avg ${group.avgSeverity.toStringAsFixed(1)}',
        ),
        leading: CircleAvatar(
          backgroundColor: AppColors.severityColor(group.maxSeverity, scheme)
              .withValues(alpha: 0.2),
          child: Text('${group.count}'),
        ),
        children: groupReviews
            .map((r) => ReviewCard(review: r))
            .toList(),
      ),
    );
  }
}
