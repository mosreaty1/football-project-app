import 'package:flutter/material.dart';

import '../models/match.dart';
import '../theme/app_theme.dart';
import 'team_badge.dart';

/// The big "MATCH DAY LIVE" gradient promo card at the top of the
/// Home / Explore tab.
class HeroMatchCard extends StatelessWidget {
  final FootballMatch match;

  const HeroMatchCard({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        decoration: const BoxDecoration(gradient: AppColors.heroGradient),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.emoji_events, size: 14, color: Colors.white),
                      SizedBox(width: 6),
                      Text('Premier League', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Text('MATCH', style: AppTextStyles.display),
            const Text('DAY', style: AppTextStyles.display),
            Text('LIVE', style: AppTextStyles.display.copyWith(color: Colors.white.withValues(alpha: 0.55))),
            const SizedBox(height: 10),
            Text(
              'CATCH THE THRILL - LIVE ON\nSTRIQ APP',
              style: AppTextStyles.body.copyWith(color: Colors.white.withValues(alpha: 0.85), height: 1.4),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                SizedBox(
                  width: 56,
                  height: 34,
                  child: Stack(
                    children: [
                      TeamBadge(team: match.home, size: 34),
                      Positioned(
                        left: 22,
                        child: TeamBadge(team: match.away, size: 34),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                Text('vs', style: AppTextStyles.body.copyWith(color: Colors.white70)),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(match.venueOrChannel, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13)),
                    Text(match.time, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
