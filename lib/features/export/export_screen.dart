import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:review_classifier/core/providers/app_providers.dart';
import 'package:share_plus/share_plus.dart';

class ExportScreen extends ConsumerStatefulWidget {
  const ExportScreen({super.key});

  @override
  ConsumerState<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends ConsumerState<ExportScreen> {
  bool _busy = false;

  Future<void> _export(String format) async {
    final session = ref.read(activeSessionProvider).valueOrNull;
    if (session == null || session.reviews.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No completed session to export')),
      );
      return;
    }

    setState(() => _busy = true);
    try {
      final export = ref.read(exportServiceProvider);
      final file = switch (format) {
        'pdf' => await export.exportPdf(session),
        'csv' => await export.exportCsv(session),
        'json' => await export.exportJson(session),
        _ => throw ArgumentError('Unknown format'),
      };
      await Share.shareXFiles([XFile(file.path)], text: 'Review Classifier export');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Export failed: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(activeSessionProvider).valueOrNull;
    final hasData = session != null && session.reviews.isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Export')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              hasData
                  ? 'Export ${session.reviews.length} classified reviews'
                  : 'Complete an analysis to enable export',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _busy || !hasData ? null : () => _export('pdf'),
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text('Export PDF'),
            ),
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: _busy || !hasData ? null : () => _export('csv'),
              icon: const Icon(Icons.table_chart),
              label: const Text('Export CSV'),
            ),
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: _busy || !hasData ? null : () => _export('json'),
              icon: const Icon(Icons.data_object),
              label: const Text('Export JSON'),
            ),
            if (_busy) ...[
              const SizedBox(height: 24),
              const Center(child: CircularProgressIndicator()),
            ],
          ],
        ),
      ),
    );
  }
}
