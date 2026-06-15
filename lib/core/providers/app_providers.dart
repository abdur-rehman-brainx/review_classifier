import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:review_classifier/core/network/openai_config.dart';
import 'package:review_classifier/models/analysis_session.dart';
import 'package:review_classifier/models/raw_review.dart';
import 'package:review_classifier/models/review_category.dart';
import 'package:review_classifier/repositories/session_repository.dart';
import 'package:review_classifier/services/export_service.dart';
import 'package:review_classifier/services/openai_service.dart';

final sessionRepositoryProvider = Provider<SessionRepository>((ref) {
  return SessionRepository();
});

final openAiConfigProvider = Provider<OpenAiConfig>((ref) {
  final key = OpenAiConfig.readApiKeyFromEnvironment() ?? '';
  final model = OpenAiConfig.readModelFromEnvironment();
  return OpenAiConfig(apiKey: key, model: model);
});

final openAiServiceProvider = Provider<OpenAIService>((ref) {
  final config = ref.watch(openAiConfigProvider);
  final service = OpenAIService(config);
  ref.onDispose(service.dispose);
  return service;
});

final exportServiceProvider = Provider<ExportService>((ref) => ExportService());

final activeSessionProvider =
    AsyncNotifierProvider<ActiveSessionNotifier, AnalysisSession?>(
  ActiveSessionNotifier.new,
);

class ActiveSessionNotifier extends AsyncNotifier<AnalysisSession?> {
  @override
  Future<AnalysisSession?> build() async {
    final repo = ref.read(sessionRepositoryProvider);
    await repo.init();
    return repo.getActiveSession();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = AsyncData(await build());
  }

  Future<void> setActive(AnalysisSession session) async {
    final repo = ref.read(sessionRepositoryProvider);
    await repo.saveSession(session);
    state = AsyncData(session);
  }
}

enum AnalysisStep { processing, callingAi, generatingInsights, complete, error }

class AnalysisState {
  const AnalysisState({
    this.sessionId,
    this.completed = 0,
    this.total = 0,
    this.step = AnalysisStep.processing,
    this.message,
    this.isRunning = false,
  });

  final String? sessionId;
  final int completed;
  final int total;
  final AnalysisStep step;
  final String? message;
  final bool isRunning;

  double get progress => total == 0 ? 0 : completed / total;

  AnalysisState copyWith({
    String? sessionId,
    int? completed,
    int? total,
    AnalysisStep? step,
    String? message,
    bool? isRunning,
  }) =>
      AnalysisState(
        sessionId: sessionId ?? this.sessionId,
        completed: completed ?? this.completed,
        total: total ?? this.total,
        step: step ?? this.step,
        message: message ?? this.message,
        isRunning: isRunning ?? this.isRunning,
      );
}

class AnalysisRunnerNotifier extends Notifier<AnalysisState> {
  @override
  AnalysisState build() => const AnalysisState();

  Future<void> runAnalysis({
    required String sessionId,
    required List<String> reviewTexts,
  }) async {
    final config = ref.read(openAiConfigProvider);
    if (!config.isConfigured) {
      state = state.copyWith(
        step: AnalysisStep.error,
        message: OpenAiConfig.missingKeyMessage,
        isRunning: false,
      );
      return;
    }

    final repo = ref.read(sessionRepositoryProvider);
    final openAi = ref.read(openAiServiceProvider);
    final total = reviewTexts.length;

    state = AnalysisState(
      sessionId: sessionId,
      completed: 0,
      total: total,
      step: AnalysisStep.processing,
      isRunning: true,
    );

    final rawReviews = reviewTexts
        .asMap()
        .entries
        .map(
          (e) => RawReview(
            clientReviewId: '${sessionId}_${e.key}',
            sessionId: sessionId,
            text: e.value,
          ),
        )
        .toList();

    try {
      final classified = await openAi.analyzeBatchReviews(
        rawReviews,
        onProgress: (completed, tot, step) {
          state = state.copyWith(
            completed: completed,
            total: tot,
            step: step == 'Generating Insights'
                ? AnalysisStep.generatingInsights
                : AnalysisStep.callingAi,
          );
        },
      );

      state = state.copyWith(step: AnalysisStep.generatingInsights);
      final insights = await openAi.generateInsights(sessionId, classified);

      final failedCount = classified.where((r) => r.failed).length;
      final session = AnalysisSession(
        id: sessionId,
        createdAt: DateTime.now(),
        status: failedCount > 0
            ? SessionStatus.partialFailure
            : SessionStatus.completed,
        reviewCount: total,
        reviews: classified,
        insights: insights,
      );

      await repo.saveSession(session);
      await ref.read(activeSessionProvider.notifier).setActive(session);

      state = state.copyWith(
        completed: total,
        step: AnalysisStep.complete,
        isRunning: false,
      );
    } on OpenAIException catch (e) {
      state = state.copyWith(
        step: AnalysisStep.error,
        message: e.message,
        isRunning: false,
      );
    } catch (e) {
      state = state.copyWith(
        step: AnalysisStep.error,
        message: e.toString(),
        isRunning: false,
      );
    }
  }
}

final analysisRunnerProvider =
    NotifierProvider<AnalysisRunnerNotifier, AnalysisState>(
  AnalysisRunnerNotifier.new,
);
