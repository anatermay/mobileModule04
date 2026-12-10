
import 'package:flutter/material.dart';

import 'package:diary_app/pages/diary_page.dart';
import 'package:diary_app/pages/calendar_page.dart';
import 'package:diary_app/pages/statistics_page.dart';
import 'package:diary_app/pages/profile_page.dart';

import 'package:diary_app/services/auth_service.dart';
import 'package:diary_app/user_interface/optional_themes/themes_manager.dart';
import 'package:diary_app/user_interface/optional_themes/theme_controller.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  final ThemeController _themeController = ThemeController.instance;

  static const List<Widget> _pages = [
    DiaryPage(),
    CalendarPage(),
    StatisticsPage(),
    ProfilePage(),
  ];

  static const List<String> _titles = [
    'My Diary',
    'Calendar',
    'Statistics',
    'My Profile',
  ];

  String _themeName(AvailableThemes theme) {
    return switch (theme) {
      AvailableThemes.main => 'AnaTerMay',
      AvailableThemes.darkacademy => 'Dark Academy',
      AvailableThemes.grimoire => 'Grimoire',
      AvailableThemes.minimalist => 'Minimalist',
      AvailableThemes.blackveilbrides => 'Black Veil Brides',
      AvailableThemes.imminence => 'Imminence',
      AvailableThemes.motionlessinwhite => 'Motionless in White',
      AvailableThemes.nirvana => 'Nirvana',
      AvailableThemes.pinkFloyd => 'Pink Floyd',
      AvailableThemes.spiritbox => 'Spiritbox',
      AvailableThemes.theprettyreckless => 'The Pretty Reckless',
      AvailableThemes.threedaysgrace => 'Three Days Grace',
    };
  }

  void _showAppearanceSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: FractionallySizedBox(
            heightFactor: 0.75,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                  child: Row(
                    children: [
                      const Icon(Icons.palette_outlined),
                      const SizedBox(width: 12),
                      Text(
                        'Appearance',
                        style: Theme.of(sheetContext).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: ValueListenableBuilder<AvailableThemes>(
                    valueListenable: _themeController.currentTheme,
                    builder: (context, selectedTheme, child) {
                      return ListView(
                        children: AvailableThemes.values.map((theme) {
                          final isSelected = theme == selectedTheme;

                          return ListTile(
                            title: Text(_themeName(theme)),
                            leading: Icon(
                              isSelected
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_unchecked,
                            ),
                            trailing: isSelected
                                ? const Icon(Icons.check)
                                : null,
                            selected: isSelected,
                            onTap: () {
                              _themeController.setTheme(theme);
                              Navigator.pop(sheetContext);
                            },
                          );
                        }).toList(),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _signOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Sign out'),
          content: const Text(
            'Are you sure you want to sign out?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Sign out'),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    try {
      await AuthService().signOut();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not sign out: $error'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        actions: [
          IconButton(
            tooltip: 'Appearance',
            icon: const Icon(Icons.palette_outlined),
            onPressed: _showAppearanceSheet,
          ),
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout),
            onPressed: _signOut,
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Diary',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Calendar',
          ),
          NavigationDestination(
            icon: Icon(Icons.pie_chart_outline),
            selectedIcon: Icon(Icons.pie_chart),
            label: 'Statistics',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
