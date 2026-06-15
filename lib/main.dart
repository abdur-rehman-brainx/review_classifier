import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:review_classifier/app.dart';

/// Configure OpenAI: copy `.env.example` to `.env` and set `OPENAI_API_KEY`.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: '.env');
  } on FileNotFoundError {
    dotenv.testLoad();
    if (kDebugMode) {
      debugPrint(
        'No .env asset found. Copy .env.example to .env, set OPENAI_API_KEY, '
        'list .env under flutter assets in pubspec.yaml, then run again.',
      );
    }
  }
  await Hive.initFlutter();
  runApp(const ProviderScope(child: ReviewClassifierApp()));
}
