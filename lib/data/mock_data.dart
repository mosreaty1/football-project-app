import 'package:flutter/material.dart';

import '../models/league.dart';
import '../models/match.dart';
import '../models/player.dart';
import '../models/team.dart';

/// Static sample data used to populate the STRIQ UI screens.
class MockData {
  MockData._();

  static const realMadrid = Team(
    name: 'Real Madrid',
    shortName: 'Real Madrid',
    abbreviation: 'RMA',
    color: Color(0xFF5B6BFF),
  );
  static const manCity = Team(
    name: 'Manchester City',
    shortName: 'Man City',
    abbreviation: 'MCI',
    color: Color(0xFF6CABDD),
  );
  static const ipswich = Team(
    name: 'Ipswich Town',
    shortName: 'Ipswich',
    abbreviation: 'IPS',
    color: Color(0xFF3E6BFF),
  );
  static const arsenal = Team(
    name: 'Arsenal',
    shortName: 'Arsenal',
    abbreviation: 'ARS',
    color: Color(0xFFDB3A34),
  );
  static const sheffieldUtd = Team(
    name: 'Sheffield United',
    shortName: 'Sheffield U.',
    abbreviation: 'SHU',
    color: Color(0xFFE0212B),
  );
  static const manUnited = Team(
    name: 'Manchester United',
    shortName: 'Man United',
    abbreviation: 'MUN',
    color: Color(0xFFDA291C),
  );

  static const List<League> leagues = [
    League(name: 'Premier League', abbreviation: 'EPL', color: Color(0xFF3E1A78), icon: Icons.emoji_events),
    League(name: 'Champions League', abbreviation: 'UCL', color: Color(0xFF0E2A6E), icon: Icons.stars),
    League(name: 'La Liga', abbreviation: 'LGA', color: Color(0xFFEE8434), icon: Icons.sports_soccer),
    League(name: 'Bundesliga', abbreviation: 'BUN', color: Color(0xFFD3010C), icon: Icons.shield),
    League(name: 'Serie A', abbreviation: 'SEA', color: Color(0xFF0D8C4B), icon: Icons.circle),
    League(name: 'Ligue 1', abbreviation: 'LG1', color: Color(0xFF0A5CBF), icon: Icons.hexagon),
  ];

  static const List<FootballMatch> homeFixtures = [
    FootballMatch(
      home: ipswich,
      away: arsenal,
      homeScore: 3,
      awayScore: 2,
      time: '12:20AM',
      venueOrChannel: 'FOX TV+  •  FULL TIME',
      status: MatchStatus.live,
      competition: 'Premier League',
      date: 'Saturday, Dec 25',
    ),
    FootballMatch(
      home: manCity,
      away: manUnited,
      homeScore: 1,
      awayScore: 1,
      time: '3:00PM',
      venueOrChannel: 'STRIQ APP  •  FULL TIME',
      status: MatchStatus.finished,
      competition: 'Premier League',
      date: 'Saturday, Dec 25',
    ),
  ];

  static const List<FootballMatch> leagueFixtures = [
    FootballMatch(
      home: sheffieldUtd,
      away: manUnited,
      time: '1:20AM',
      venueOrChannel: 'SF Field',
      status: MatchStatus.live,
      competition: 'Premier League on Striq App',
      date: 'Today',
    ),
    FootballMatch(
      home: manCity,
      away: arsenal,
      homeScore: 4,
      awayScore: 2,
      time: '26:00',
      venueOrChannel: 'Etihad Stadium',
      status: MatchStatus.live,
      competition: 'Premier League on Striq App',
      date: 'Today',
    ),
    FootballMatch(
      home: realMadrid,
      away: manCity,
      time: '12:00',
      venueOrChannel: 'Santiago Bernabeu',
      status: MatchStatus.upcoming,
      competition: 'Premier League on Striq App',
      date: '28 December 2025',
    ),
  ];

  static const featuredMatch = FootballMatch(
    home: realMadrid,
    away: manCity,
    time: '12:00 UTC+3',
    venueOrChannel: '28 DECEMBER 2025',
    status: MatchStatus.upcoming,
    competition: 'Premier League',
    date: '28 DECEMBER 2025',
  );

  static const haaland = Player(
    firstName: 'Erling',
    lastName: 'Haaland',
    jerseyNumber: '09',
    position: 'FWD',
    club: 'MAN',
    season: '2025 Season',
    overviewStats: [
      PlayerStat(label: 'Jersey', value: '#09'),
      PlayerStat(label: 'Position', value: 'FWD'),
      PlayerStat(label: 'Club', value: 'MAN'),
    ],
    detailedStats: [
      PlayerStat(label: 'Appearances', value: '31'),
      PlayerStat(label: 'Goals', value: '28'),
      PlayerStat(label: 'Assists', value: '6'),
      PlayerStat(label: 'Shots on Target', value: '74'),
      PlayerStat(label: 'Minutes Played', value: '2,610'),
      PlayerStat(label: 'Yellow Cards', value: '2'),
    ],
  );
}
