import 'package:flutter/material.dart';
import 'package:review_classifier/models/review_category.dart';

class AppColors {
  static Color categoryColor(ReviewCategory category, ColorScheme scheme) =>
      switch (category) {
        ReviewCategory.highPriorityIssue => scheme.error,
        ReviewCategory.regularPriorityIssue => scheme.tertiary,
        ReviewCategory.featureRequest => scheme.primary,
        ReviewCategory.positiveReview => Colors.green.shade600,
      };

  static Color severityColor(int severity, ColorScheme scheme) {
    if (severity <= 3) return scheme.outline;
    if (severity <= 6) return scheme.tertiary;
    return scheme.error;
  }
}

ThemeData buildAppTheme({required Brightness brightness}) {
  final seed = const Color(0xFF1565C0);
  final colorScheme = ColorScheme.fromSeed(
    seedColor: seed,
    brightness: brightness,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    appBarTheme: AppBarTheme(
      centerTitle: false,
      backgroundColor: colorScheme.surface,
      foregroundColor: colorScheme.onSurface,
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      height: 72,
    ),
  );
}
