import '../models/disaster_category.dart';

class OfflinePreparednessPack {
  const OfflinePreparednessPack({
    required this.category,
    required this.quickSteps,
    required this.essentialItems,
  });

  final DisasterType category;
  final List<String> quickSteps;
  final List<String> essentialItems;
}

class OfflineCacheService {
  OfflineCacheService._();
  static final OfflineCacheService instance = OfflineCacheService._();

  bool _offlineModeEnabled = true;
  bool get isOfflineReady => _offlineModeEnabled;

  void setOfflineMode(bool enabled) {
    _offlineModeEnabled = enabled;
  }

  static const Map<DisasterType, OfflinePreparednessPack> _bundledPacks = {
    DisasterType.flood: OfflinePreparednessPack(
      category: DisasterType.flood,
      quickSteps: [
        'Move to higher ground immediately.',
        'Avoid walking or driving through floodwater.',
        'Shut off main electrical breaker if safe.',
      ],
      essentialItems: [
        '3-day drinking water supply',
        'Waterproof document pouch',
        'Flashlight & spare batteries',
      ],
    ),
    DisasterType.earthquake: OfflinePreparednessPack(
      category: DisasterType.earthquake,
      quickSteps: [
        'Drop, Cover, and Hold On.',
        'Stay away from glass and heavy furniture.',
        'Expect aftershocks after shaking stops.',
      ],
      essentialItems: [
        'First-aid kit',
        'Sturdy shoes near bed',
        'Whistle for signaling',
      ],
    ),
    DisasterType.fire: OfflinePreparednessPack(
      category: DisasterType.fire,
      quickSteps: [
        'Stay low under smoke.',
        'Feel doors before opening.',
        'Get out, stay out, and call 101/112.',
      ],
      essentialItems: [
        'Working smoke alarm',
        'ABC fire extinguisher',
        'Escape ladder (if multi-story)',
      ],
    ),
  };

  OfflinePreparednessPack getPack(DisasterType type) {
    return _bundledPacks[type] ??
        OfflinePreparednessPack(
          category: type,
          quickSteps: const [
            'Follow local authority alerts.',
            'Keep your 72-hour kit within reach.',
            'Check on family and neighbors.',
          ],
          essentialItems: const [
            '72-hour water & food',
            'Charged power bank',
            'Offline emergency contacts',
          ],
        );
  }
}
