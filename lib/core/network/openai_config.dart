import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:review_classifier/core/constants/app_constants.dart';

class OpenAiConfig {
  const OpenAiConfig({
    required this.apiKey,
    this.model = AppConstants.defaultModel,
  });

  final String apiKey;
  final String model;

  bool get isConfigured => apiKey.trim().isNotEmpty;

  static String? readApiKeyFromEnvironment() {
    if (dotenv.isInitialized) {
      final fromDotEnv = dotenv.env[AppConstants.apiKeyEnv]?.trim();
      if (fromDotEnv != null && fromDotEnv.isNotEmpty) return fromDotEnv;
    }
    const fromDefine = String.fromEnvironment(AppConstants.apiKeyEnv);
    if (fromDefine.isNotEmpty) return fromDefine;
    return null;
  }

  static String readModelFromEnvironment() {
    if (dotenv.isInitialized) {
      final fromDotEnv = dotenv.env[AppConstants.modelEnv]?.trim();
      if (fromDotEnv != null && fromDotEnv.isNotEmpty) return fromDotEnv;
    }
    return AppConstants.defaultModel;
  }

  static String get missingKeyMessage =>
      'OpenAI API key is not configured.\n\n'
      'Copy .env.example to .env, set OPENAI_API_KEY and OPENAI_MODEL, '
      'ensure .env is listed under flutter assets in pubspec.yaml, '
      'then run: flutter run';
}
