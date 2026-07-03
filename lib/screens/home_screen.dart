import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_top_bar.dart';
import '../widgets/hero_match_card.dart';
import '../widgets/match_list_tile.dart';
import '../widgets/segmented_tab_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;
  final _tabs = const ['Explore', 'Stats', 'Lineup', 'Highlights'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(title: 'Home'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          SegmentedTabBar(
            tabs: _tabs,
            selectedIndex: _tabIndex,
            onSelected: (i) => setState(() => _tabIndex = i),
          ),
          const SizedBox(height: 18),
          const HeroMatchCard(match: MockData.featuredMatch),
          const SizedBox(height: 10),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(4, (i) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == 0 ? 16 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: i == 0 ? AppColors.textPrimary : AppColors.textMuted.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 20),
          Text(MockData.homeFixtures.first.date, style: AppTextStyles.subheading),
          const SizedBox(height: 14),
          for (final match in MockData.homeFixtures) ...[
            MatchListTile(match: match),
            const SizedBox(height: 14),
          ],
        ],
      ),
    );
  }
}
