import 'package:flutter/material.dart';

import '../models/team.dart';

/// A stylized stand-in for a club crest: a colored shield bearing the
/// team's abbreviation, since real club logos aren't bundled with the app.
class TeamBadge extends StatelessWidget {
  final Team team;
  final double size;

  const TeamBadge({super.key, required this.team, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [team.color, team.color.withValues(alpha: 0.6)],
        ),
        boxShadow: [
          BoxShadow(
            color: team.color.withValues(alpha: 0.35),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        team.abbreviation,
        style: TextStyle(
          fontSize: size * 0.3,
          fontWeight: FontWeight.w900,
          color: Colors.white,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
