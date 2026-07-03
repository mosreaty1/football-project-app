import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/player.dart';
import '../theme/app_theme.dart';
import '../widgets/app_top_bar.dart';
import '../widgets/segmented_tab_bar.dart';

class PlayerProfileScreen extends StatefulWidget {
  final Player player;

  const PlayerProfileScreen({super.key, this.player = MockData.haaland});

  @override
  State<PlayerProfileScreen> createState() => _PlayerProfileScreenState();
}

class _PlayerProfileScreenState extends State<PlayerProfileScreen> {
  int _tabIndex = 0;
  bool _following = true;
  final _tabs = const ['Overview', 'Stats'];

  @override
  Widget build(BuildContext context) {
    final player = widget.player;
    return Scaffold(
      appBar: const AppTopBar(title: 'Player'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          _PlayerHeader(
            player: player,
            following: _following,
            onFollowToggle: () => setState(() => _following = !_following),
          ),
          const SizedBox(height: 22),
          SegmentedTabBar(
            tabs: _tabs,
            selectedIndex: _tabIndex,
            onSelected: (i) => setState(() => _tabIndex = i),
          ),
          const SizedBox(height: 18),
          if (_tabIndex == 0) _OverviewCard(player: player) else _StatsGrid(player: player),
        ],
      ),
    );
  }
}

class _PlayerHeader extends StatelessWidget {
  final Player player;
  final bool following;
  final VoidCallback onFollowToggle;

  const _PlayerHeader({
    required this.player,
    required this.following,
    required this.onFollowToggle,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: AspectRatio(
        aspectRatio: 4 / 5,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              decoration: const BoxDecoration(gradient: AppColors.headerGradient),
            ),
            Align(
              alignment: Alignment.center,
              child: Icon(
                Icons.person,
                size: 220,
                color: Colors.white.withValues(alpha: 0.12),
              ),
            ),
            Positioned(
              left: 20,
              bottom: 20,
              right: 20,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      player.fullName,
                      style: AppTextStyles.display.copyWith(fontSize: 30),
                    ),
                  ),
                  GestureDetector(
                    onTap: onFollowToggle,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
                      ),
                      child: Text(
                        following ? 'FOLLOWING' : 'FOLLOW',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  final Player player;

  const _OverviewCard({required this.player});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(player.season, style: AppTextStyles.subheading),
              const Icon(Icons.chevron_right, color: AppColors.textMuted),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final stat in player.overviewStats)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(stat.label, style: AppTextStyles.body),
                    const SizedBox(height: 6),
                    Text(stat.value, style: AppTextStyles.heading.copyWith(fontSize: 22)),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  final Player player;

  const _StatsGrid({required this.player});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 14,
      crossAxisSpacing: 14,
      childAspectRatio: 1.5,
      children: [
        for (final stat in player.detailedStats)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(stat.value, style: AppTextStyles.display.copyWith(fontSize: 26)),
                const SizedBox(height: 6),
                Text(stat.label, style: AppTextStyles.body),
              ],
            ),
          ),
      ],
    );
  }
}
