class AppConstants {
  static const String appName = 'Review Classifier';
  static const int maxReviewsPerSession = 100;
  static const int batchSize = 5;
  static const int parallelBatches = 3;
  static const int maxRetries = 3;
  static const String openAiBaseUrl = 'https://api.openai.com/v1';
  static const String defaultModel = 'gpt-4o-mini';
  static const String sessionsBoxName = 'analysis_sessions';
  static const String activeSessionKey = 'active_session_id';
  static const String promptVersion = 'v1';

  static const String apiKeyEnv = 'OPENAI_API_KEY';
  static const String modelEnv = 'OPENAI_MODEL';
}
