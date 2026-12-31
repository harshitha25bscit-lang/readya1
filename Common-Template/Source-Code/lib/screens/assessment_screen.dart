import 'package:material_ui/material_ui.dart';

import '../models/disaster_category.dart';
import '../models/preparedness_assessment.dart';
import '../services/assessment_storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/feedback_helpers.dart';
import 'checklist_screen.dart';
import 'preparedness_info_screen.dart';

class AssessmentScreen extends StatefulWidget {
  const AssessmentScreen({
    super.key,
    required this.category,
    this.existing,
  });

  final DisasterCategory category;
  final SavedAssessment? existing;

  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen> {
  final Map<String, bool> _answers = {};
  AssessmentResult? _result;
  SavedAssessment? _savedEntry;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    if (existing != null) {
      _answers.addAll(existing.answers);
      _result = existing.result;
      _savedEntry = existing;
    }
  }

  void _submit() {
    final storage = AssessmentStorageService.instance;
    final entry = _savedEntry == null
        ? storage.save(category: widget.category, answers: _answers)
        : (storage.update(id: _savedEntry!.id, answers: _answers) ??
            storage.save(category: widget.category, answers: _answers));
    setState(() {
      _savedEntry = entry;
      _result = entry.result;
    });
    AppFeedback.showSuccess(
      context,
      'Saved ${widget.category.title} readiness score: ${entry.result.scorePercent}%',
    );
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
                        const SizedBox(height: AppSpacing.sm),
                        Wrap(
                          spacing: AppSpacing.sm,
                          children: [
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.crispWhite,
                                side: const BorderSide(
                                  color: AppColors.crispWhite,
                                ),
                              ),
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        ChecklistScreen(result: _result!),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.checklist_rounded),
                              label: const Text('Action Plan'),
                            ),
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.crispWhite,
                                side: const BorderSide(
                                  color: AppColors.crispWhite,
                                ),
                              ),
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => PreparednessInfoScreen(
                                      category: widget.category,
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.menu_book_outlined),
                              label: const Text('Safety Guide'),
                            ),
                          ],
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
