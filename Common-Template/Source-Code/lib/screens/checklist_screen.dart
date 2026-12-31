import 'package:material_ui/material_ui.dart';

import '../models/preparedness_assessment.dart';
import '../theme/app_theme.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({
    super.key,
    required this.result,
  });

  final AssessmentResult result;

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  final Set<String> _completedIds = {};

  String _priorityLabel(int weight) {
    if (weight >= 30) return 'HIGH';
    if (weight >= 25) return 'MEDIUM';
    return 'STANDARD';
  }

  Color _priorityColor(int weight) {
    if (weight >= 30) return AppColors.accentOrange;
    if (weight >= 25) return AppColors.primaryBlue;
    return AppColors.mutedSlate;
  }

  @override
  Widget build(BuildContext context) {
    final items = [...widget.result.missingActions]
      ..sort((a, b) => b.weight.compareTo(a.weight));

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.result.category.title} Action Plan'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: items.isEmpty
              ? const Center(
                  child: Text('All safety checks are complete!'),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    final done = _completedIds.contains(item.id);
                    final priority = _priorityLabel(item.weight);
                    final badgeColor = _priorityColor(item.weight);

                    return Card(
                      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: CheckboxListTile(
                        value: done,
                        activeColor: AppColors.primaryBlue,
                        onChanged: (checked) {
                          setState(() {
                            if (checked == true) {
                              _completedIds.add(item.id);
                            } else {
                              _completedIds.remove(item.id);
                            }
                          });
                        },
                        title: Text(
                          item.prompt,
                          style: TextStyle(
                            decoration:
                                done ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: badgeColor.withValues(alpha: 0.12),
                                borderRadius:
                                    BorderRadius.circular(AppRadii.pill),
                              ),
                              child: Text(
                                '$priority PRIORITY',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: badgeColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
