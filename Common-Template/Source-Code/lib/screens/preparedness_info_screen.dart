import 'package:material_ui/material_ui.dart';

import '../models/disaster_category.dart';
import '../services/offline_cache_service.dart';
import '../theme/app_theme.dart';

class PreparednessInfoScreen extends StatelessWidget {
  const PreparednessInfoScreen({
    super.key,
    required this.category,
  });

  final DisasterCategory category;

  List<({String phase, List<String> tips})> _guidesFor(DisasterType type) {
    return switch (type) {
      DisasterType.flood => const [
          (
            phase: 'Before',
            tips: [
              'Store 3 days of drinking water and non-perishable food.',
              'Keep important documents in a waterproof pouch.',
              'Identify high-ground evacuation routes.',
            ],
          ),
          (
            phase: 'During',
            tips: [
              'Move immediately to higher ground.',
              'Never walk, swim, or drive through floodwaters.',
              'Turn off utilities if instructed by authorities.',
            ],
          ),
          (
            phase: 'After',
            tips: [
              'Avoid floodwater due to contamination and downed lines.',
              'Photograph damage for insurance before cleaning.',
            ],
          ),
        ],
      DisasterType.earthquake => const [
          (
            phase: 'Before',
            tips: [
              'Anchor heavy furniture and water heaters to walls.',
              'Keep sturdy shoes and a flashlight near your bed.',
            ],
          ),
          (
            phase: 'During',
            tips: [
              'Drop to your hands and knees.',
              'Cover your head and neck under a sturdy table.',
              'Hold On until shaking stops.',
            ],
          ),
          (
            phase: 'After',
            tips: [
              'Expect aftershocks and check for gas leaks.',
              'Use text messages instead of calls to keep lines clear.',
            ],
          ),
        ],
      DisasterType.fire => const [
          (
            phase: 'Before',
            tips: [
              'Test smoke alarms monthly and replace batteries yearly.',
              'Practice two exit routes from every room.',
            ],
          ),
          (
            phase: 'During',
            tips: [
              'Stay low under smoke and feel doors before opening.',
              'Get out, stay out, and call emergency services.',
            ],
          ),
          (
            phase: 'After',
            tips: [
              'Do not re-enter until firefighters declare it safe.',
            ],
          ),
        ],
      _ => const [
          (
            phase: 'Before',
            tips: [
              'Prepare a 72-hour emergency kit with water, food, and meds.',
              'Keep power banks charged and offline contacts saved.',
            ],
          ),
          (
            phase: 'During',
            tips: [
              'Follow official local alerts and shelter-in-place orders.',
              'Conserve phone battery and stay indoors away from windows.',
            ],
          ),
          (
            phase: 'After',
            tips: [
              'Check on neighbors and report hazards to local authorities.',
            ],
          ),
        ],
    };
  }

  @override
  Widget build(BuildContext context) {
    final guides = _guidesFor(category.type);
    final offlinePack = OfflineCacheService.instance.getPack(category.type);

    return Scaffold(
      appBar: AppBar(
        title: Text('${category.title} Safety Guide'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              if (OfflineCacheService.instance.isOfflineReady)
                Card(
                  color: AppColors.softBlue,
                  margin: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.offline_pin,
                              color: AppColors.primaryBlue,
                              size: 18,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Offline Quick-Reference Pack',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(color: AppColors.primaryBlue),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        ...offlinePack.essentialItems.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              '• $item',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ...guides
                .map(
                  (section) => Card(
                    margin: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryBlue,
                              borderRadius:
                                  BorderRadius.circular(AppRadii.pill),
                            ),
                            child: Text(
                              section.phase.toUpperCase(),
                              style: const TextStyle(
                                color: AppColors.crispWhite,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          ...section.tips.map(
                            (tip) => Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.check_circle_outline,
                                    size: 18,
                                    color: AppColors.accentOrange,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(child: Text(tip)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}
