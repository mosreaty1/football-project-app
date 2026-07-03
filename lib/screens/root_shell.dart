import 'package:flutter/material.dart';

import '../widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'matches_screen.dart';
import 'placeholder_screen.dart';
import 'player_profile_screen.dart';

/// Hosts the five bottom-navigation destinations behind a single
/// persistent nav bar, matching the STRIQ design's tab structure.
class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  static const _screens = [
    HomeScreen(),
    MatchesScreen(),
    PlaceholderScreen(title: 'News', icon: Icons.article_outlined),
    PlaceholderScreen(title: 'Standings', icon: Icons.emoji_events_outlined),
    PlayerProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}
