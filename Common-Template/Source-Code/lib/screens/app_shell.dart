import 'package:material_ui/material_ui.dart';

import '../theme/responsive.dart';
import 'emergency_contacts_screen.dart';
import 'home_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import 'safety_guidelines_screen.dart';
import 'saved_assessments_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        onNavigateToTab: (index) => setState(() => _selectedIndex = index),
      ),
      const SafetyGuidelinesScreen(),
      const SavedAssessmentsScreen(),
      const NotificationsScreen(),
      const EmergencyContactsScreen(),
      const ProfileScreen(),
    ];

    final isMobile = Responsive.isMobile(context);
    final isDesktop = Responsive.isDesktop(context);

    const railDestinations = [
      NavigationRailDestination(
        icon: Icon(Icons.dashboard_outlined),
        selectedIcon: Icon(Icons.dashboard),
        label: Text('Dashboard'),
      ),
      NavigationRailDestination(
        icon: Icon(Icons.menu_book_outlined),
        selectedIcon: Icon(Icons.menu_book),
        label: Text('Guides'),
      ),
      NavigationRailDestination(
        icon: Icon(Icons.history_outlined),
        selectedIcon: Icon(Icons.history),
        label: Text('Saved'),
      ),
      NavigationRailDestination(
        icon: Icon(Icons.notifications_outlined),
        selectedIcon: Icon(Icons.notifications),
        label: Text('Alerts'),
      ),
      NavigationRailDestination(
        icon: Icon(Icons.contact_phone_outlined),
        selectedIcon: Icon(Icons.contact_phone),
        label: Text('Contacts'),
      ),
      NavigationRailDestination(
        icon: Icon(Icons.person_outline),
        selectedIcon: Icon(Icons.person),
        label: Text('Profile'),
      ),
    ];

    return Scaffold(
      body: isMobile
          ? IndexedStack(
              index: _selectedIndex,
              children: screens,
            )
          : Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  extended: isDesktop,
                  onDestinationSelected: (index) =>
                      setState(() => _selectedIndex = index),
                  destinations: railDestinations,
                ),
                const VerticalDivider(width: 1, thickness: 1),
                Expanded(
                  child: IndexedStack(
                    index: _selectedIndex,
                    children: screens,
                  ),
                ),
              ],
            ),
      bottomNavigationBar: isMobile
          ? NavigationBar(
              selectedIndex: _selectedIndex > 4 ? 4 : _selectedIndex,
              onDestinationSelected: (index) =>
                  setState(() => _selectedIndex = index),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard),
                  label: 'Dashboard',
                ),
                NavigationDestination(
                  icon: Icon(Icons.menu_book_outlined),
                  selectedIcon: Icon(Icons.menu_book),
                  label: 'Guides',
                ),
                NavigationDestination(
                  icon: Icon(Icons.history_outlined),
                  selectedIcon: Icon(Icons.history),
                  label: 'Saved',
                ),
                NavigationDestination(
                  icon: Icon(Icons.notifications_outlined),
                  selectedIcon: Icon(Icons.notifications),
                  label: 'Alerts',
                ),
                NavigationDestination(
                  icon: Icon(Icons.contact_phone_outlined),
                  selectedIcon: Icon(Icons.contact_phone),
                  label: 'Contacts',
                ),
              ],
            )
          : null,
    );
  }
}
