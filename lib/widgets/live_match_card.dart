import 'package:flutter/material.dart';

import '../models/match.dart';
import '../theme/app_theme.dart';
import 'team_badge.dart';

/// The rounded card used on the Matches screen: competition label up top,
/// a live badge + kickoff time, two crests either side of the score/time
/// and the team names underneath.
class LiveMatchCard extends StatelessWidget {
  final FootballMatch match;

  const LiveMatchCard({super.key, required this.match});

  bool get _hasScore => match.homeScore != null && match.awayScore != null;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          Text(match.competition, style: AppTextStyles.body),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TeamBadge(team: match.home, size: 46),
              Column(
                children: [
                  if (match.status == MatchStatus.live)
                    const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.circle, size: 8, color: AppColors.live),
                        SizedBox(width: 4),
                        Text('Live', style: TextStyle(color: AppColors.live, fontWeight: FontWeight.w700, fontSize: 12)),
                      ],
                    ),
                  const SizedBox(height: 4),
                  Text(
                    _hasScore ? '${match.homeScore} - ${match.awayScore}' : match.time,
                    style: AppTextStyles.display.copyWith(fontSize: 26),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _hasScore ? match.time : match.venueOrChannel,
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
              TeamBadge(team: match.away, size: 46),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(match.home.shortName.toUpperCase(), style: AppTextStyles.subheading),
              const Text('vs', style: AppTextStyles.caption),
              Text(match.away.shortName.toUpperCase(), style: AppTextStyles.subheading),
            ],
          ),
        ],
      ),
    );
  }
}
