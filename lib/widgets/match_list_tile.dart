import 'package:flutter/material.dart';

import '../models/match.dart';
import '../theme/app_theme.dart';

/// A compact fixture row, e.g. "IPSWICH TOWN  3" over "ARSENAL  2"
/// as seen on the Home screen fixture list.
class MatchListTile extends StatelessWidget {
  final FootballMatch match;

  const MatchListTile({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _TeamRow(color: match.home.color, name: match.home.shortName, score: match.homeScore),
          const SizedBox(height: 10),
          _TeamRow(color: match.away.color, name: match.away.shortName, score: match.awayScore),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(match.venueOrChannel.split('•').first.trim(), style: AppTextStyles.caption),
              const SizedBox(width: 10),
              const Text('|', style: AppTextStyles.caption),
              const SizedBox(width: 10),
              if (match.venueOrChannel.contains('•'))
                Text(match.venueOrChannel.split('•').last.trim(), style: AppTextStyles.caption),
              const Spacer(),
              if (match.status == MatchStatus.live) ...[
                const Icon(Icons.circle, size: 8, color: AppColors.live),
                const SizedBox(width: 4),
                const Text('Live', style: TextStyle(color: AppColors.live, fontWeight: FontWeight.w700, fontSize: 12)),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _TeamRow extends StatelessWidget {
  final Color color;
  final String name;
  final int? score;

  const _TeamRow({required this.color, required this.name, required this.score});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 4, height: 20, color: color, margin: const EdgeInsets.only(right: 10)),
        Expanded(
          child: Text(
            name.toUpperCase(),
            style: AppTextStyles.subheading.copyWith(fontWeight: FontWeight.w800),
          ),
        ),
        const Icon(Icons.play_arrow_rounded, size: 16, color: AppColors.textMuted),
        const SizedBox(width: 8),
        Text('${score ?? '-'}', style: AppTextStyles.heading),
      ],
    );
  }
}
