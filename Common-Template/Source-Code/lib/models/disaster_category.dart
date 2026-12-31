import 'package:material_ui/material_ui.dart';

enum DisasterType {
  flood,
  earthquake,
  fire,
  cyclone,
  medical,
  powerOutage,
}

class DisasterCategory {
  const DisasterCategory({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final DisasterType type;
  final String title;
  final String subtitle;
  final IconData icon;

  static const List<DisasterCategory> all = [
    DisasterCategory(
      type: DisasterType.flood,
      title: 'Flood',
      subtitle: 'Water rise & evacuation',
      icon: Icons.water_damage_outlined,
    ),
    DisasterCategory(
      type: DisasterType.earthquake,
      title: 'Earthquake',
      subtitle: 'Drop, cover & hold on',
      icon: Icons.landscape_outlined,
    ),
    DisasterCategory(
      type: DisasterType.fire,
      title: 'Fire',
      subtitle: 'Smoke & exit routes',
      icon: Icons.local_fire_department_outlined,
    ),
    DisasterCategory(
      type: DisasterType.cyclone,
      title: 'Cyclone',
      subtitle: 'High winds & shelter',
      icon: Icons.cyclone_outlined,
    ),
    DisasterCategory(
      type: DisasterType.medical,
      title: 'Medical',
      subtitle: 'First aid & emergency',
      icon: Icons.medical_services_outlined,
    ),
    DisasterCategory(
      type: DisasterType.powerOutage,
      title: 'Power Outage',
      subtitle: 'Backup & communications',
      icon: Icons.power_off_outlined,
    ),
  ];
}
