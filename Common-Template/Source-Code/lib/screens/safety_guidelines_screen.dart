import 'package:material_ui/material_ui.dart';

import '../models/disaster_category.dart';
import '../theme/app_theme.dart';

class SafetyGuidelinesScreen extends StatefulWidget {
  const SafetyGuidelinesScreen({super.key});

  @override
  State<SafetyGuidelinesScreen> createState() => _SafetyGuidelinesScreenState();
}

class _SafetyGuidelinesScreenState extends State<SafetyGuidelinesScreen> {
  DisasterCategory _selected = DisasterCategory.all.first;

  ({List<String> dos, List<String> donts}) _guidelinesFor(DisasterType type) {
    return switch (type) {
      DisasterType.flood => (
          dos: [
            'Move to higher ground immediately.',
            'Listen to official emergency broadcasts.',
            'Shut off electricity at the main breaker if safe.',
          ],
          donts: [
            'Do not walk or drive through moving floodwater.',
            'Do not touch wet electrical equipment.',
          ],
        ),
      DisasterType.earthquake => (
          dos: [
            'Drop, Cover, and Hold On under sturdy furniture.',
            'Stay away from glass, windows, and heavy shelves.',
          ],
          donts: [
            'Do not use elevators during or after shaking.',
            'Do not run outside while the building is shaking.',
          ],
        ),
      DisasterType.fire => (
          dos: [
            'Crawl low under smoke to the nearest exit.',
            'Close doors behind you to slow fire spread.',
          ],
          donts: [
            'Do not open a door that feels hot to the touch.',
            'Do not re-enter a burning building.',
          ],
        ),
      _ => (
          dos: [
            'Keep your 72-hour emergency kit accessible.',
            'Follow official local authority instructions.',
          ],
          donts: [
            'Do not spread unverified rumors.',
            'Do not ignore evacuation orders.',
          ],
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final guide = _guidelinesFor(_selected.type);

    return Scaffold(
      appBar: AppBar(title: const Text('Safety Guidelines')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: DisasterCategory.all.map((cat) {
                    final active = cat.type == _selected.type;
                    return Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.xs),
                      child: ChoiceChip(
                        label: Text(cat.title),
                        selected: active,
                        selectedColor: AppColors.primaryBlue,
                        labelStyle: TextStyle(
                          color: active
                              ? AppColors.crispWhite
                              : AppColors.slateInk,
                        ),
                        onSelected: (_) => setState(() => _selected = cat),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'DOs',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              color: AppColors.primaryBlue,
                            ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      ...guide.dos.map(
                        (item) => ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(
                            Icons.check_circle,
                            color: AppColors.primaryBlue,
                            size: 20,
                          ),
                          title: Text(item),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "DON'Ts",
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              color: AppColors.accentOrange,
                            ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      ...guide.donts.map(
                        (item) => ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(
                            Icons.cancel,
                            color: AppColors.accentOrange,
                            size: 20,
                          ),
                          title: Text(item),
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
    );
  }
}
