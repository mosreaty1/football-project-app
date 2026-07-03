import 'package:flutter/material.dart';

import '../models/league.dart';

class LeagueSelector extends StatelessWidget {
  final List<League> leagues;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const LeagueSelector({
    super.key,
    required this.leagues,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: leagues.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final league = leagues[index];
          final selected = index == selectedIndex;
          return GestureDetector(
            onTap: () => onSelected(index),
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? Colors.white : league.color,
                border: selected ? null : Border.all(color: Colors.white.withValues(alpha: 0.08)),
              ),
              alignment: Alignment.center,
              child: Icon(
                league.icon,
                color: selected ? league.color : Colors.white.withValues(alpha: 0.85),
                size: 22,
              ),
            ),
          );
        },
      ),
    );
  }
}
