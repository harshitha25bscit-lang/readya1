import 'package:material_ui/material_ui.dart';

import '../services/park_service.dart';
import '../theme/responsive.dart';
import 'explore_map_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'reports_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final ParkService _parkService = ParkService();
  int _selectedIndex = 0;

  void _onFavoritesChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        parkService: _parkService,
        onFavoritesChanged: _onFavoritesChanged,
        onNavigateToSaved: () => setState(() => _selectedIndex = 2),
      ),
      ExploreMapScreen(
        parkService: _parkService,
        onFavoritesChanged: _onFavoritesChanged,
      ),
      FavoritesScreen(
        parkService: _parkService,
        onFavoritesChanged: _onFavoritesChanged,
      ),
      const ReportsScreen(),
      ProfileScreen(parkService: _parkService),
    ];

    final isMobile = Responsive.isMobile(context);
    final isDesktop = Responsive.isDesktop(context);

    const railDestinations = [
      NavigationRailDestination(
        icon: Icon(Icons.home_outlined),
        selectedIcon: Icon(Icons.home),
        label: Text('Home'),
      ),
      NavigationRailDestination(
        icon: Icon(Icons.map_outlined),
        selectedIcon: Icon(Icons.map),
        label: Text('Explore Map'),
      ),
      NavigationRailDestination(
        icon: Icon(Icons.favorite_border),
        selectedIcon: Icon(Icons.favorite),
        label: Text('Favorites'),
      ),
      NavigationRailDestination(
        icon: Icon(Icons.report_outlined),
        selectedIcon: Icon(Icons.report),
        label: Text('Reports'),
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
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) =>
                  setState(() => _selectedIndex = index),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.map_outlined),
                  selectedIcon: Icon(Icons.map),
                  label: 'Explore Map',
                ),
                NavigationDestination(
                  icon: Icon(Icons.favorite_border),
                  selectedIcon: Icon(Icons.favorite),
                  label: 'Favorites',
                ),
                NavigationDestination(
                  icon: Icon(Icons.report_outlined),
                  selectedIcon: Icon(Icons.report),
                  label: 'Reports',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: 'Profile',
                ),
              ],
            )
          : null,
    );
  }
}
