import 'package:material_ui/material_ui.dart';

import '../models/disaster_category.dart';
import '../models/preparedness_assessment.dart';
import '../theme/app_theme.dart';

class AssessmentScreen extends StatefulWidget {
  const AssessmentScreen({
    super.key,
    required this.category,
  });

  final DisasterCategory category;

  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen> {
  final Map<String, bool> _answers = {};
  AssessmentResult? _result;

  void _submit() {
    final result = PreparednessAssessmentBank.calculateScore(
      category: widget.category,
      answers: _answers,
    );
    setState(() => _result = result);
  }

  @override
  Widget build(BuildContext context) {
    final questions =
        PreparednessAssessmentBank.questionsFor(widget.category.type);
    final answeredCount = _answers.length;
    final progress =
        questions.isEmpty ? 0.0 : answeredCount / questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.category.title} Assessment'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                borderRadius: BorderRadius.circular(AppRadii.pill),
                backgroundColor: AppColors.softBlue,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColors.accentOrange,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              if (_result != null) ...[
                Card(
                  color: AppColors.primaryBlue,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      children: [
                        Text(
                          '${_result!.scorePercent}%',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                color: AppColors.crispWhite,
                                fontSize: 36,
                              ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          _result!.readinessLevel,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.accentOrange,
                                  ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '${_result!.answeredYes} of ${_result!.totalQuestions} checks ready',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppColors.softBlue,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (_result!.missingActions.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Card(
                    color: AppColors.crispWhite,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadii.md),
                      side: const BorderSide(color: AppColors.accentOrange),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Missing Safety Actions',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(color: AppColors.accentOrange),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          ..._result!.missingActions.map(
                            (m) => Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.warning_amber_rounded,
                                    size: 16,
                                    color: AppColors.accentOrange,
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      m.prompt,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.md),
              ],
              ...questions.map((q) {
                final value = _answers[q.id];
                return Card(
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          q.prompt,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Row(
                          children: [
                            Expanded(
                              child: ChoiceChip(
                                label: const Text('Yes, Ready'),
                                selected: value == true,
                                selectedColor: AppColors.softBlue,
                                onSelected: (_) =>
                                    setState(() => _answers[q.id] = true),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: ChoiceChip(
                                label: const Text('Not Yet'),
                                selected: value == false,
                                selectedColor: AppColors.softBorder,
                                onSelected: (_) =>
                                    setState(() => _answers[q.id] = false),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: AppSpacing.md),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.accentOrange,
                  foregroundColor: AppColors.crispWhite,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: _submit,
                child: const Text('Calculate Readiness Score'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
