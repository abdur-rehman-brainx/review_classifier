import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:review_classifier/app.dart';
import 'package:review_classifier/core/providers/app_providers.dart';
import 'package:review_classifier/models/analysis_session.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;

  setUpAll(() async {
    tempDir = Directory.systemTemp.createTempSync('review_classifier_test');
    Hive.init(tempDir.path);
  });

  tearDownAll(() {
    try {
      tempDir.deleteSync(recursive: true);
    } catch (_) {}
  });

  testWidgets('App renders navigation shell', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeSessionProvider.overrideWith(() => _EmptySessionNotifier()),
        ],
        child: const ReviewClassifierApp(),
      ),
    );
    await tester.pump();
    expect(find.text('Dashboard'), findsWidgets);
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}

class _EmptySessionNotifier extends ActiveSessionNotifier {
  @override
  Future<AnalysisSession?> build() async => null;
}
