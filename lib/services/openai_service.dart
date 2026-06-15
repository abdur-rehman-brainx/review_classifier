import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:review_classifier/core/constants/app_constants.dart';
import 'package:review_classifier/core/network/openai_config.dart';
import 'package:review_classifier/models/classification.dart';
import 'package:review_classifier/models/classified_review.dart';
import 'package:review_classifier/models/product_insights.dart';
import 'package:review_classifier/models/raw_review.dart';
import 'package:review_classifier/models/review_category.dart';

typedef AnalysisProgressCallback = void Function(int completed, int total, String step);

class OpenAIException implements Exception {
  OpenAIException(this.message, {this.statusCode});
  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

class OpenAIService {
  OpenAIService(this._config, {http.Client? client})
      : _client = client ?? http.Client();

  final OpenAiConfig _config;
  final http.Client _client;

  static const _systemPrompt = '''
You classify mobile app store reviews. Return JSON only.
Categories (exact strings): "High Priority Issue", "Regular Priority Issue", "Feature Request", "Positive Review".
Sentiment: "Negative", "Neutral", "Positive".
Severity: integer 1-10 (10 = most severe).
Theme: short noun phrase 3-80 chars.
Summary: 1-2 sentences grounded in the review text only.
''';

  Future<Classification> classifyReview(String reviewText) async {
    _ensureConfigured();
    final body = _chatBody(
      userContent:
          'Classify this review:\n\n${_truncate(reviewText)}\n\n'
          'Return JSON: {"category":"...","sentiment":"...","severity":N,"theme":"...","summary":"..."}',
    );
    final json = await _postChat(body);
    return _parseClassification(json);
  }

  Future<List<ClassifiedReview>> analyzeBatchReviews(
    List<RawReview> reviews, {
    AnalysisProgressCallback? onProgress,
  }) async {
    _ensureConfigured();
    final results = <ClassifiedReview>[];
    final total = reviews.length;
    var completed = 0;

    onProgress?.call(0, total, 'Processing');

    for (var i = 0; i < reviews.length; i += AppConstants.batchSize) {
      final chunk = reviews.skip(i).take(AppConstants.batchSize).toList();
      onProgress?.call(completed, total, 'Calling AI');

      for (final raw in chunk) {
        var attempts = 0;
        while (attempts < AppConstants.maxRetries) {
          try {
            final classification = await classifyReview(raw.text);
            results.add(ClassifiedReview.fromRaw(raw, classification));
            break;
          } on OpenAIException catch (e) {
            if (e.statusCode == 429) {
              await _backoff(attempts);
              attempts++;
              continue;
            }
            results.add(_failedReview(raw, e.message));
            break;
          } catch (e) {
            attempts++;
            if (attempts >= AppConstants.maxRetries) {
              results.add(_failedReview(raw, e.toString()));
            } else {
              await Future<void>.delayed(Duration(milliseconds: 500 * attempts));
            }
          }
        }
        completed++;
        onProgress?.call(completed, total, 'Calling AI');
      }

      if (i + AppConstants.batchSize < reviews.length) {
        await Future<void>.delayed(const Duration(milliseconds: 300));
      }
    }

    onProgress?.call(total, total, 'Generating Insights');
    return results;
  }

  Future<ProductInsights> generateInsights(
    String sessionId,
    List<ClassifiedReview> reviews,
  ) async {
    _ensureConfigured();
    final successful = reviews.where((r) => !r.failed).toList();
    final stats = _buildStats(successful);

    final body = _chatBody(
      userContent:
          'Generate product insights for ${successful.length} classified app reviews.\n'
          'Stats: $stats\n'
          'Sample summaries: ${successful.take(15).map((r) => r.classification.summary).join(" | ")}\n\n'
          'Return JSON:\n'
          '{"executiveSummary":"...","recommendations":[{"title":"...","description":"...","priority":"High|Medium|Low"}],'
          '"sentimentPercentages":{"negative":N,"neutral":N,"positive":N},'
          '"topCriticalIssue":"...","topFeatureRequest":"..."}',
    );

    final json = await _postChat(body);
    return ProductInsights(
      sessionId: sessionId,
      executiveSummary: json['executiveSummary'] as String? ?? '',
      recommendations: (json['recommendations'] as List<dynamic>? ?? [])
          .map((e) => InsightRecommendation(
                title: e['title'] as String? ?? '',
                description: e['description'] as String? ?? '',
                priority: e['priority'] as String? ?? 'Medium',
              ))
          .toList(),
      sentimentPercentages: SentimentPercentages(
        negative: _toDouble(json['sentimentPercentages']?['negative']),
        neutral: _toDouble(json['sentimentPercentages']?['neutral']),
        positive: _toDouble(json['sentimentPercentages']?['positive']),
      ),
      topCriticalIssue: json['topCriticalIssue'] as String?,
      topFeatureRequest: json['topFeatureRequest'] as String?,
      promptVersion: AppConstants.promptVersion,
    );
  }

  void _ensureConfigured() {
    if (!_config.isConfigured) {
      throw OpenAIException(OpenAiConfig.missingKeyMessage);
    }
  }

  Map<String, dynamic> _chatBody({required String userContent}) => {
        'model': _config.model,
        'response_format': {'type': 'json_object'},
        'messages': [
          {'role': 'system', 'content': _systemPrompt},
          {'role': 'user', 'content': userContent},
        ],
        'temperature': 0.2,
      };

  Future<Map<String, dynamic>> _postChat(Map<String, dynamic> body) async {
    final response = await _client
        .post(
          Uri.parse('${AppConstants.openAiBaseUrl}/chat/completions'),
          headers: {
            'Authorization': 'Bearer ${_config.apiKey}',
            'Content-Type': 'application/json',
          },
          body: jsonEncode(body),
        )
        .timeout(const Duration(seconds: 60));

    if (response.statusCode == 401) {
      throw OpenAIException(
        'Invalid API key. Check OPENAI_API_KEY in your .env file.',
        statusCode: 401,
      );
    }
    if (response.statusCode == 429) {
      throw OpenAIException('Rate limited. Retrying…', statusCode: 429);
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw OpenAIException(
        'OpenAI error (${response.statusCode}): ${response.body}',
        statusCode: response.statusCode,
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final content = (decoded['choices'] as List).first['message']['content'] as String;
    return jsonDecode(content) as Map<String, dynamic>;
  }

  Classification _parseClassification(Map<String, dynamic> json) {
    final category = ReviewCategoryX.fromDisplay(json['category'] as String? ?? '') ??
        ReviewCategory.regularPriorityIssue;
    final sentiment =
        ReviewSentimentX.fromDisplay(json['sentiment'] as String? ?? '') ??
            ReviewSentiment.neutral;
    var severity = (json['severity'] as num?)?.toInt() ?? 5;
    severity = severity.clamp(1, 10);

    return Classification(
      category: category,
      sentiment: sentiment,
      severity: severity,
      theme: (json['theme'] as String? ?? 'General').trim(),
      summary: (json['summary'] as String? ?? '').trim(),
      promptVersion: AppConstants.promptVersion,
      needsReview: ReviewCategoryX.fromDisplay(json['category'] as String? ?? '') == null,
    );
  }

  ClassifiedReview _failedReview(RawReview raw, String reason) => ClassifiedReview(
        clientReviewId: raw.clientReviewId,
        sessionId: raw.sessionId,
        text: raw.text,
        classification: const Classification(
          category: ReviewCategory.regularPriorityIssue,
          sentiment: ReviewSentiment.neutral,
          severity: 1,
          theme: 'Unclassified',
          summary: 'Classification failed',
        ),
        failed: true,
        failureReason: reason,
      );

  String _truncate(String text, [int max = 2000]) =>
      text.length <= max ? text : '${text.substring(0, max)}…';

  String _buildStats(List<ClassifiedReview> reviews) {
    final byCat = <String, int>{};
    for (final r in reviews) {
      final label = r.classification.category.displayLabel;
      byCat[label] = (byCat[label] ?? 0) + 1;
    }
    return byCat.entries.map((e) => '${e.key}: ${e.value}').join(', ');
  }

  double _toDouble(dynamic v) => (v as num?)?.toDouble() ?? 0;

  Future<void> _backoff(int attempt) async {
    final seconds = [1, 2, 4, 8, 16][attempt.clamp(0, 4)];
    await Future<void>.delayed(Duration(seconds: seconds));
  }

  void dispose() => _client.close();
}
