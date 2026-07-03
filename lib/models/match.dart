import 'team.dart';

enum MatchStatus { live, upcoming, finished }

class FootballMatch {
  final Team home;
  final Team away;
  final int? homeScore;
  final int? awayScore;
  final String time;
  final String venueOrChannel;
  final MatchStatus status;
  final String competition;
  final String date;

  const FootballMatch({
    required this.home,
    required this.away,
    this.homeScore,
    this.awayScore,
    required this.time,
    required this.venueOrChannel,
    required this.status,
    required this.competition,
    required this.date,
  });
}
