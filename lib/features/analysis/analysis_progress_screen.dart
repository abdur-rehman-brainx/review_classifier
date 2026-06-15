import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:review_classifier/core/providers/app_providers.dart';

class AnalysisProgressScreen extends ConsumerStatefulWidget {
  const AnalysisProgressScreen({
    super.key,
    required this.sessionId,
    required this.reviewCount,
  });

  final String sessionId;
  final int reviewCount;

  @override
  ConsumerState<AnalysisProgressScreen> createState() =>
      _AnalysisProgressScreenState();
}

class _AnalysisProgressScreenState extends ConsumerState<AnalysisProgressScreen> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(analysisRunnerProvider);

    ref.listen(analysisRunnerProvider, (prev, next) {
      if (next.step == AnalysisStep.complete) {
        final router = GoRouter.of(context);
        Future<void>.delayed(const Duration(milliseconds: 800), () {
          if (!mounted) return;
          router.go('/');
        });
      }
    });

    final stepLabel = switch (state.step) {
      AnalysisStep.processing => 'Processing',
      AnalysisStep.callingAi => 'Calling AI',
      AnalysisStep.generatingInsights => 'Generating Insights',
      AnalysisStep.complete => 'Complete',
      AnalysisStep.error => 'Error',
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analysis Progress'),
        automaticallyImplyLeading: !state.isRunning,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(stepLabel, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text('${state.completed} / ${state.total > 0 ? state.total : widget.reviewCount}'),
            const SizedBox(height: 24),
            LinearProgressIndicator(
              value: state.total > 0 ? state.progress : null,
            ),
            const SizedBox(height: 24),
            _StepRow(
              label: 'Processing',
              active: state.step.index >= AnalysisStep.processing.index,
              done: state.step.index > AnalysisStep.processing.index,
            ),
            _StepRow(
              label: 'Calling AI',
              active: state.step.index >= AnalysisStep.callingAi.index,
              done: state.step.index > AnalysisStep.callingAi.index,
            ),
            _StepRow(
              label: 'Generating Insights',
              active: state.step.index >= AnalysisStep.generatingInsights.index,
              done: state.step == AnalysisStep.complete,
            ),
            if (state.step == AnalysisStep.error) ...[
              const SizedBox(height: 24),
              Text(
                state.message ?? 'Analysis failed',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () => context.go('/import'),
                child: const Text('Back to Import'),
              ),
            ],
            if (state.step == AnalysisStep.complete) ...[
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => context.go('/'),
                child: const Text('View Dashboard'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.label,
    required this.active,
    required this.done,
  });

  final String label;
  final bool active;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        done
            ? Icons.check_circle
            : active
                ? Icons.radio_button_checked
                : Icons.radio_button_off,
        color: done
            ? Colors.green
            : active
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.outline,
      ),
      title: Text(label),
    );
  }
}
