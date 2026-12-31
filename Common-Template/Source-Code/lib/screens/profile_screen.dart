import 'package:material_ui/material_ui.dart';

import '../services/assessment_storage_service.dart';
import '../services/auth_service.dart';
import '../services/offline_cache_service.dart';
import '../theme/app_theme.dart';
import 'auth_screen.dart';
import 'emergency_contacts_screen.dart';
import 'saved_assessments_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final savedCount = AssessmentStorageService.instance.getAll().length;
    final user = AuthService.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Settings')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 28,
                        backgroundColor: AppColors.primaryBlue,
                        child: Icon(
                          Icons.shield_outlined,
                          color: AppColors.crispWhite,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user?.name ?? 'READYA Member',
                              style: textTheme.titleMedium,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              user?.email ?? '$savedCount saved assessments',
                              style: textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Card(
                margin: EdgeInsets.zero,
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(
                        Icons.history_rounded,
                        color: AppColors.primaryBlue,
                      ),
                      title: const Text('Saved Assessments'),
                      subtitle: Text('$savedCount assessments stored'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const SavedAssessmentsScreen(),
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.contact_phone_outlined,
                        color: AppColors.accentOrange,
                      ),
                      title: const Text('Emergency Contacts'),
                      subtitle: const Text('Official helplines & family'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const EmergencyContactsScreen(),
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: const Icon(Icons.notifications_outlined),
                      title: const Text('Emergency alerts'),
                      subtitle: const Text('Real-time readiness & safety updates'),
                      value: _notificationsEnabled,
                      onChanged: (value) =>
                          setState(() => _notificationsEnabled = value),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: const Icon(Icons.offline_pin_outlined),
                      title: const Text('Offline preparedness mode'),
                      subtitle: const Text('Access safety guides without internet'),
                      value: OfflineCacheService.instance.isOfflineReady,
                      onChanged: (value) => setState(
                        () => OfflineCacheService.instance.setOfflineMode(value),
                      ),
                    ),
                    const Divider(height: 1),
                    const ListTile(
                      leading: Icon(Icons.info_outline),
                      title: Text('About READYA'),
                      subtitle: Text('Disaster Preparedness System v1.0.0'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.logout,
                        color: AppColors.accentOrange,
                      ),
                      title: const Text(
                        'Sign Out',
                        style: TextStyle(
                          color: AppColors.accentOrange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onTap: () {
                        AuthService.instance.logout();
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute<void>(
                            builder: (_) => const AuthScreen(),
                          ),
                          (_) => false,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
