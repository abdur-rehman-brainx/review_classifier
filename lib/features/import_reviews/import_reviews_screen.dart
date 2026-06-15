import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:review_classifier/core/network/openai_config.dart';
import 'package:review_classifier/core/providers/app_providers.dart';
import 'package:review_classifier/core/utils/review_parser.dart';

class ImportReviewsScreen extends ConsumerStatefulWidget {
  const ImportReviewsScreen({super.key});

  @override
  ConsumerState<ImportReviewsScreen> createState() => _ImportReviewsScreenState();
}

class _ImportReviewsScreenState extends ConsumerState<ImportReviewsScreen> {
  final _controller = TextEditingController();
  List<String> _parsedReviews = [];
  String? _error;
  String? _sourceLabel;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _parseFromText() {
    setState(() {
      _error = null;
      try {
        _parsedReviews = ReviewParser.parsePaste(_controller.text);
        ReviewParser.validateCount(_parsedReviews);
        _sourceLabel = 'Paste';
      } catch (e) {
        _parsedReviews = [];
        _error = e.toString();
      }
    });
  }

  Future<void> _pickFile(List<String> extensions, String label) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: extensions,
      withData: true,
    );
    if (result == null || result.files.isEmpty) return;

    final bytes = result.files.single.bytes;
    if (bytes == null) return;
    final content = String.fromCharCodes(bytes);

    setState(() {
      _error = null;
      try {
        _parsedReviews = label == 'CSV'
            ? ReviewParser.parseCsv(content)
            : ReviewParser.parseJson(content);
        ReviewParser.validateCount(_parsedReviews);
        _sourceLabel = label;
        _controller.text = '${_parsedReviews.length} reviews loaded from $label';
      } catch (e) {
        _parsedReviews = [];
        _error = e.toString();
      }
    });
  }

  Future<void> _startAnalyze() async {
    if (_parsedReviews.isEmpty) {
      _parseFromText();
    }
    if (_parsedReviews.isEmpty) {
      setState(() => _error = 'Add reviews before analyzing.');
      return;
    }

    final config = ref.read(openAiConfigProvider);
    if (!config.isConfigured) {
      setState(() => _error = OpenAiConfig.missingKeyMessage);
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Start analysis?'),
        content: Text(
          'Analyze ${_parsedReviews.length} reviews using OpenAI (${config.model})?\n\n'
          'API usage is billed to your OpenAI account.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Analyze')),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final repo = ref.read(sessionRepositoryProvider);
    final draft = repo.createDraftSession();
    final sessionId = draft.id;

    ref.read(analysisRunnerProvider.notifier).runAnalysis(
          sessionId: sessionId,
          reviewTexts: List.from(_parsedReviews),
        );

    if (!mounted) return;
    context.push('/analysis/$sessionId?count=${_parsedReviews.length}');
  }

  @override
  Widget build(BuildContext context) {
    final hasKey = ref.watch(openAiConfigProvider).isConfigured;

    return Scaffold(
      appBar: AppBar(title: const Text('Import Reviews')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (!hasKey)
            Card(
              color: Theme.of(context).colorScheme.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  OpenAiConfig.missingKeyMessage,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onErrorContainer,
                  ),
                ),
              ),
            ),
          const SizedBox(height: 8),
          Text(
            'Paste reviews (one per line) or use --- between reviews',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _controller,
            maxLines: 12,
            decoration: const InputDecoration(
              hintText: 'Paste review text here…',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => _parseFromText(),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _pickFile(['csv'], 'CSV'),
                  icon: const Icon(Icons.table_chart),
                  label: const Text('CSV'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _pickFile(['json'], 'JSON'),
                  icon: const Icon(Icons.data_object),
                  label: const Text('JSON'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (_parsedReviews.isNotEmpty)
            Text(
              '${_parsedReviews.length} reviews ready'
              '${_sourceLabel != null ? ' ($_sourceLabel)' : ''}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ],
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _parsedReviews.isNotEmpty || _controller.text.trim().isNotEmpty
                ? _startAnalyze
                : null,
            icon: const Icon(Icons.play_arrow),
            label: const Text('Analyze'),
          ),
        ],
      ),
    );
  }
}
