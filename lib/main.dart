import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'bloc/pulse_bloc.dart';
import 'screens/discover_screen.dart';
import 'screens/library_screen.dart';
import 'screens/search_screen.dart';
import 'screens/splash_screen.dart';
import 'services/itunes_api_service.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';
import 'widgets/mini_player.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final storage = StorageService(prefs);
  final api = ItunesApiService();

  runApp(
    BlocProvider(
      create: (_) => PulseBloc(storage: storage, api: api),
      child: const PulseApp(),
    ),
  );
}

class PulseApp extends StatelessWidget {
  const PulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.select<PulseBloc, bool>(
      (bloc) => bloc.state.isDarkMode,
    );

    return MaterialApp(
      title: 'Pulse',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: const PulseSplashGate(child: PulseHomeShell()),
    );
  }
}

class PulseHomeShell extends StatefulWidget {
  const PulseHomeShell({super.key});

  @override
  State<PulseHomeShell> createState() => _PulseHomeShellState();
}

class _PulseHomeShellState extends State<PulseHomeShell> {
  int _currentIndex = 0;

  static const _screens = [DiscoverScreen(), SearchScreen(), LibraryScreen()];
  static const _navItems = [
    (
      icon: Icons.explore_outlined,
      selectedIcon: Icons.explore_rounded,
      label: 'Discover',
    ),
    (
      icon: Icons.search_rounded,
      selectedIcon: Icons.search_rounded,
      label: 'Search',
    ),
    (
      icon: Icons.library_music_outlined,
      selectedIcon: Icons.library_music_rounded,
      label: 'Library',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final c = context.pulseColors;
    final body = Stack(
      children: [
        IndexedStack(index: _currentIndex, children: _screens),
        const Positioned(left: 0, right: 0, bottom: 0, child: MiniPlayer()),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 760) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  backgroundColor: c.surface,
                  selectedIndex: _currentIndex,
                  onDestinationSelected: (i) =>
                      setState(() => _currentIndex = i),
                  labelType: NavigationRailLabelType.all,
                  indicatorColor: c.primary.withValues(alpha: 0.18),
                  selectedIconTheme: IconThemeData(color: c.primary),
                  unselectedIconTheme: IconThemeData(color: c.textMuted),
                  selectedLabelTextStyle: TextStyle(
                    color: c.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                  unselectedLabelTextStyle: TextStyle(
                    color: c.textMuted,
                    fontSize: 12,
                  ),
                  destinations: [
                    for (final item in _navItems)
                      NavigationRailDestination(
                        icon: Icon(item.icon),
                        selectedIcon: Icon(item.selectedIcon),
                        label: Text(item.label),
                      ),
                  ],
                ),
                VerticalDivider(width: 1, color: c.border),
                Expanded(child: body),
              ],
            ),
          );
        }

        return Scaffold(
          body: body,
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: c.surface,
              border: Border(top: BorderSide(color: c.border)),
            ),
            child: NavigationBar(
              height: 68,
              backgroundColor: c.surface,
              indicatorColor: c.primary.withValues(alpha: 0.18),
              selectedIndex: _currentIndex,
              onDestinationSelected: (i) => setState(() => _currentIndex = i),
              destinations: [
                for (final item in _navItems)
                  NavigationDestination(
                    icon: Icon(item.icon, color: c.textMuted),
                    selectedIcon: Icon(item.selectedIcon, color: c.primary),
                    label: item.label,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
