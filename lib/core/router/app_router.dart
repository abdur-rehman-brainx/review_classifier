import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:review_classifier/features/analysis/analysis_progress_screen.dart';
import 'package:review_classifier/features/dashboard/dashboard_screen.dart';
import 'package:review_classifier/features/export/export_screen.dart';
import 'package:review_classifier/features/feature_requests/feature_requests_screen.dart';
import 'package:review_classifier/features/high_priority/high_priority_screen.dart';
import 'package:review_classifier/features/import_reviews/import_reviews_screen.dart';
import 'package:review_classifier/features/insights/insights_screen.dart';
import 'package:review_classifier/features/positive_feedback/positive_feedback_screen.dart';
import 'package:review_classifier/features/reviews/reviews_screen.dart';
import 'package:review_classifier/features/shell/app_shell.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: '/',
            name: 'dashboard',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: DashboardScreen(),
            ),
          ),
          GoRoute(
            path: '/import',
            name: 'import',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ImportReviewsScreen(),
            ),
          ),
          GoRoute(
            path: '/reviews',
            name: 'reviews',
            pageBuilder: (context, state) {
              final tab = state.uri.queryParameters['tab'];
              return NoTransitionPage(child: ReviewsScreen(initialTab: tab));
            },
          ),
          GoRoute(
            path: '/insights',
            name: 'insights',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: InsightsScreen(),
            ),
          ),
          GoRoute(
            path: '/export',
            name: 'export',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ExportScreen(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/analysis/:sessionId',
        name: 'analysisProgress',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final sessionId = state.pathParameters['sessionId']!;
          final count =
              int.tryParse(state.uri.queryParameters['count'] ?? '') ?? 0;
          return AnalysisProgressScreen(
            sessionId: sessionId,
            reviewCount: count,
          );
        },
      ),
      GoRoute(
        path: '/issues/high',
        name: 'highPriorityIssues',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => HighPriorityScreen(
          themeFilter: state.uri.queryParameters['theme'],
        ),
      ),
      GoRoute(
        path: '/issues/features',
        name: 'featureRequests',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => FeatureRequestsScreen(
          themeFilter: state.uri.queryParameters['theme'],
        ),
      ),
      GoRoute(
        path: '/issues/positive',
        name: 'positiveFeedback',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => PositiveFeedbackScreen(
          themeFilter: state.uri.queryParameters['theme'],
        ),
      ),
    ],
  );
});
