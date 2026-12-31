import 'package:material_ui/material_ui.dart';

import '../models/disaster_category.dart';
import '../services/assessment_storage_service.dart';
import '../services/notification_service.dart';
import '../theme/app_theme.dart';
import '../widgets/disaster_category_grid.dart';
import 'assessment_screen.dart';
import 'emergency_contacts_screen.dart';
import 'notifications_screen.dart';
import 'preparedness_info_screen.dart';
import 'safety_guidelines_screen.dart';
import 'saved_assessments_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onNavigateToTab,
  });

  final ValueChanged<int> onNavigateToTab;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DisasterType _selectedType = DisasterType.flood;

  int _averageScore() {
    final saved = AssessmentStorageService.instance.getAll();
    if (saved.isEmpty) return 0;
    final total = saved.fold<int>(0, (sum, e) => sum + e.result.scorePercent);
    return (total / saved.length).round();
  }

  String _overallLevel(int score, int count) {
    if (count == 0) return 'Start Your First Assessment';
    if (score >= 80) return 'High Readiness';
    if (score >= 50) return 'Moderate Readiness';
    return 'Needs Attention';
  }

  @override
  Widget build(BuildContext context) {
    final saved = AssessmentStorageService.instance.getAll();
    final avgScore = _averageScore();
    final unreadAlerts = NotificationService.instance.unreadCount;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.shield_outlined, color: AppColors.primaryBlue),
            SizedBox(width: 8),
            Text(
              'READYA',
              style: TextStyle(
                color: AppColors.primaryBlue,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Emergency Contacts',
            icon: const Icon(
              Icons.contact_phone_outlined,
              color: AppColors.accentOrange,
            ),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const EmergencyContactsScreen(),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Safety Alerts',
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.notifications_outlined),
                if (unreadAlerts > 0)
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: AppColors.accentOrange,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const NotificationsScreen(),
                ),
              );
              if (mounted) setState(() {});
            },
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                // Readiness Level Dashboard Hero Card
                Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue,
                    borderRadius: BorderRadius.circular(AppRadii.lg),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x221565C0),
                        blurRadius: 16,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Overall Readiness',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: AppColors.softBlue,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '$avgScore%',
                                  style: textTheme.headlineSmall?.copyWith(
                                    color: AppColors.crispWhite,
                                    fontSize: 38,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  _overallLevel(avgScore, saved.length),
                                  style: textTheme.titleSmall?.copyWith(
                                    color: AppColors.accentOrange,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const CircleAvatar(
                            radius: 32,
                            backgroundColor: Color(0x26FFFFFF),
                            child: Icon(
                              Icons.bolt_rounded,
                              color: AppColors.accentOrange,
                              size: 36,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      LinearProgressIndicator(
                        value: avgScore / 100.0,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                        backgroundColor: const Color(0x33FFFFFF),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.accentOrange,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        children: [
                          Chip(
                            backgroundColor: AppColors.crispWhite,
                            label: Text(
                              '${saved.length} Saved Assessments',
                              style: const TextStyle(
                                color: AppColors.primaryBlue,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Chip(
                            backgroundColor: AppColors.accentOrange,
                            label: Text(
                              '$unreadAlerts Active Alerts',
                              style: const TextStyle(
                                color: AppColors.crispWhite,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                // Quick Actions Row
                Text(
                  'Quick Access',
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.primaryBlue,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    _QuickActionChip(
                      icon: Icons.menu_book_outlined,
                      label: 'Safety Guides',
                      color: AppColors.primaryBlue,
                      onTap: () => widget.onNavigateToTab(1),
                    ),
                    _QuickActionChip(
                      icon: Icons.history_rounded,
                      label: 'Saved History',
                      color: AppColors.primaryBlue,
                      onTap: () async {
                        await Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const SavedAssessmentsScreen(),
                          ),
                        );
                        if (mounted) setState(() {});
                      },
                    ),
                    _QuickActionChip(
                      icon: Icons.phone_in_talk_outlined,
                      label: 'Helplines (112)',
                      color: AppColors.accentOrange,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const EmergencyContactsScreen(),
                          ),
                        );
                      },
                    ),
                    _QuickActionChip(
                      icon: Icons.rule_outlined,
                      label: 'DOs & DON\'Ts',
                      color: AppColors.accentOrange,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const SafetyGuidelinesScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),

                // Disaster Category Selection & Assessment Launcher
                Text(
                  'Start Preparedness Assessment',
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.primaryBlue,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Select a disaster category to evaluate readiness and generate your safety checklist.',
                  style: textTheme.bodySmall,
                ),
                const SizedBox(height: AppSpacing.sm),
                DisasterCategoryGrid(
                  selectedType: _selectedType,
                  onSelected: (category) async {
                    setState(() => _selectedType = category.type);
                    await Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => AssessmentScreen(category: category),
                      ),
                    );
                    if (mounted) setState(() {});
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.accentOrange,
                          foregroundColor: AppColors.crispWhite,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        icon: const Icon(Icons.assignment_turned_in_outlined),
                        label: const Text('Assess Selected'),
                        onPressed: () async {
                          final cat = DisasterCategory.all.firstWhere(
                            (c) => c.type == _selectedType,
                          );
                          await Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => AssessmentScreen(category: cat),
                            ),
                          );
                          if (mounted) setState(() {});
                        },
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primaryBlue,
                          side: const BorderSide(color: AppColors.primaryBlue),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        icon: const Icon(Icons.info_outline),
                        label: const Text('View Guide'),
                        onPressed: () {
                          final cat = DisasterCategory.all.firstWhere(
                            (c) => c.type == _selectedType,
                          );
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  PreparednessInfoScreen(category: cat),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
        ),
      ),
    );
  }
}

class _QuickActionChip extends StatelessWidget {
  const _QuickActionChip({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18, color: color),
      label: Text(
        label,
        style: const TextStyle(
          color: AppColors.slateInk,
          fontWeight: FontWeight.w600,
        ),
      ),
      style: OutlinedButton.styleFrom(
        backgroundColor: AppColors.crispWhite,
        side: const BorderSide(color: AppColors.softBorder),
      ),
    );
  }
}
