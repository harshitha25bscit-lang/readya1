import 'package:material_ui/material_ui.dart';

import '../services/assessment_storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/search_filter_bar.dart';
import 'assessment_screen.dart';
import 'checklist_screen.dart';

class SavedAssessmentsScreen extends StatefulWidget {
  const SavedAssessmentsScreen({super.key});

  @override
  State<SavedAssessmentsScreen> createState() => _SavedAssessmentsScreenState();
}

class _SavedAssessmentsScreenState extends State<SavedAssessmentsScreen> {
  final _storage = AssessmentStorageService.instance;
  String _query = '';
  String _filter = 'All';

  static const List<String> _filters = [
    'All',
    'High Readiness',
    'Moderate Readiness',
    'Needs Attention',
  ];

  Future<void> _confirmDelete(SavedAssessment item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Assessment?'),
        content: Text(
          'Remove ${item.category.title} (${item.result.scorePercent}%) from history?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.errorRed,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() => _storage.delete(item.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final allItems = _storage.getAll();
    final q = _query.trim().toLowerCase();
    final items = allItems.where((item) {
      final matchesQuery = q.isEmpty ||
          item.category.title.toLowerCase().contains(q) ||
          item.result.readinessLevel.toLowerCase().contains(q);
      final matchesFilter =
          _filter == 'All' || item.result.readinessLevel == _filter;
      return matchesQuery && matchesFilter;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Assessment History')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.xs,
                ),
                child: SearchFilterBar(
                  query: _query,
                  onQueryChanged: (val) => setState(() => _query = val),
                  filters: _filters,
                  selectedFilter: _filter,
                  onFilterChanged: (val) => setState(() => _filter = val),
                  hintText: 'Search by disaster or readiness...',
                ),
              ),
              Expanded(
                child: items.isEmpty
                    ? const Center(
                        child: Text('No matching assessments found.'),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: AppColors.primaryBlue,
                                child: Icon(
                                  item.category.icon,
                                  color: AppColors.crispWhite,
                                ),
                              ),
                              title: Text(
                                '${item.category.title} • ${item.result.scorePercent}%',
                              ),
                              subtitle: Text(item.result.readinessLevel),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    tooltip: 'Edit',
                                    icon: const Icon(
                                      Icons.edit_outlined,
                                      color: AppColors.primaryBlue,
                                    ),
                                    onPressed: () async {
                                      await Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) => AssessmentScreen(
                                            category: item.category,
                                            existing: item,
                                          ),
                                        ),
                                      );
                                      if (mounted) setState(() {});
                                    },
                                  ),
                                  IconButton(
                                    tooltip: 'Action Plan',
                                    icon: const Icon(
                                      Icons.checklist_rounded,
                                      color: AppColors.primaryBlue,
                                    ),
                                    onPressed: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              ChecklistScreen(result: item.result),
                                        ),
                                      );
                                    },
                                  ),
                                  IconButton(
                                    tooltip: 'Delete',
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: AppColors.accentOrange,
                                    ),
                                    onPressed: () => _confirmDelete(item),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
