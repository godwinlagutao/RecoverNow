import 'package:material_ui/material_ui.dart';
import '../widgets/glass_nav_bar.dart';
import 'community_screen.dart';
import 'dashboard_screen.dart';
import 'history_screen.dart';
import 'resources_screen.dart';
import 'sos_screen.dart';

class AppShell extends StatefulWidget {
  final ValueChanged<ThemeMode> onThemeModeChanged;
  final ThemeMode themeMode;

  const AppShell({
    super.key,
    required this.onThemeModeChanged,
    required this.themeMode,
  });

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardScreen(
        onThemeModeChanged: widget.onThemeModeChanged,
        themeMode: widget.themeMode,
      ),
      const HistoryScreen(),
      const CommunityScreen(),
      const ResourcesScreen(),
    ];

    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: GlassNavBar(
        selectedIndex: _index,
        onSelected: (i) => setState(() => _index = i),
        items: const [
          GlassNavItem(
            icon: Icons.home_outlined,
            selectedIcon: Icons.home,
            label: 'Home',
          ),
          GlassNavItem(
            icon: Icons.history_outlined,
            selectedIcon: Icons.history,
            label: 'History',
          ),
          GlassNavItem(
            icon: Icons.people_outline,
            selectedIcon: Icons.people,
            label: 'Community',
          ),
          GlassNavItem(
            icon: Icons.play_circle_outline,
            selectedIcon: Icons.play_circle,
            label: 'Resources',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SosScreen()),
          );
        },
        icon: const Icon(Icons.shield_outlined),
        label: const Text('SOS'),
        backgroundColor: const Color(0xFFF07F35),
        foregroundColor: Colors.white,
      ),
    );
  }
}