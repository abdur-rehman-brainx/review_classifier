import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:review_classifier/core/providers/app_providers.dart';
import 'package:review_classifier/models/analysis_session.dart';
import 'package:review_classifier/core/widgets/review_card.dart';
import 'package:review_classifier/models/review_category.dart';

class ReviewsScreen extends ConsumerStatefulWidget {
  const ReviewsScreen({super.key, this.initialTab});

  final String? initialTab;

  @override
  ConsumerState<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends ConsumerState<ReviewsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  static const _tabs = [
    (null, 'All'),
    (ReviewCategory.highPriorityIssue, 'High Priority'),
    (ReviewCategory.regularPriorityIssue, 'Regular'),
    (ReviewCategory.featureRequest, 'Features'),
    (ReviewCategory.positiveReview, 'Positive'),
  ];

  @override
  void initState() {
    super.initState();
    var initialIndex = 0;
    if (widget.initialTab != null) {
      initialIndex = _tabs.indexWhere(
        (t) => t.$1?.name == widget.initialTab || t.$2.toLowerCase() == widget.initialTab,
      );
      if (initialIndex < 0) initialIndex = 0;
    }
    _tabController = TabController(length: _tabs.length, vsync: this, initialIndex: initialIndex);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sessionAsync = ref.watch(activeSessionProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reviews'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: sessionAsync.maybeWhen(
            data: (session) => _tabs.map((t) {
              final count = t.$1 == null
                  ? session?.reviews.where((r) => !r.failed).length ?? 0
                  : session?.countByCategory(t.$1!) ?? 0;
              return Tab(text: '${t.$2} ($count)');
            }).toList(),
            orElse: () => _tabs.map((t) => Tab(text: t.$2)).toList(),
          ),
        ),
      ),
      body: sessionAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (session) {
          if (session == null || session.reviews.isEmpty) {
            return const Center(child: Text('Import and analyze reviews first.'));
          }
          return TabBarView(
            controller: _tabController,
            children: _tabs.map((t) {
              final list = t.$1 == null
                  ? session.reviews.where((r) => !r.failed).toList()
                  : session.reviewsForCategory(t.$1!);
              if (list.isEmpty) {
                return const Center(child: Text('No reviews in this category'));
              }
              return ListView.builder(
                itemCount: list.length,
                itemBuilder: (_, i) => ReviewCard(review: list[i]),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
