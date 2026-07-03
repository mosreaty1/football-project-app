class PlayerStat {
  final String label;
  final String value;

  const PlayerStat({required this.label, required this.value});
}

class Player {
  final String firstName;
  final String lastName;
  final String jerseyNumber;
  final String position;
  final String club;
  final String season;
  final List<PlayerStat> overviewStats;
  final List<PlayerStat> detailedStats;

  const Player({
    required this.firstName,
    required this.lastName,
    required this.jerseyNumber,
    required this.position,
    required this.club,
    required this.season,
    required this.overviewStats,
    required this.detailedStats,
  });

  String get fullName => '$firstName $lastName';
}
