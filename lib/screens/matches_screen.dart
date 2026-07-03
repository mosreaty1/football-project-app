import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_top_bar.dart';
import '../widgets/league_selector.dart';
import '../widgets/live_match_card.dart';

class MatchesScreen extends StatefulWidget {
  const MatchesScreen({super.key});

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> {
  int _leagueIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(title: 'Matches', trailingIcon: Icons.tune),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          const Text('Football Leagues', style: AppTextStyles.subheading),
          const SizedBox(height: 14),
          LeagueSelector(
            leagues: MockData.leagues,
            selectedIndex: _leagueIndex,
            onSelected: (i) => setState(() => _leagueIndex = i),
          ),
          const SizedBox(height: 20),
          for (final match in MockData.leagueFixtures) ...[
            LiveMatchCard(match: match),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }
}
