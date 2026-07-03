# STRIQ — Football App UI (Flutter)

A Flutter UI clone of a football companion app: live scores, fixtures across top
leagues, and player profiles. Built as a static-data UI prototype (no backend).

## Screens

- **Home** — "Explore / Stats / Lineup / Highlights" tabs, a featured match-day
  hero card, and the day's fixture list.
- **Matches** — league selector chips and live/upcoming match cards.
- **Player Profile** — player header with follow toggle, "Overview / Stats"
  tabs, season info and a detailed stats grid.

## Project structure

```
lib/
  data/mock_data.dart        sample leagues, matches, players
  models/                    Team, League, FootballMatch, Player
  screens/                   HomeScreen, MatchesScreen, PlayerProfileScreen, RootShell
  theme/app_theme.dart       colors, gradients, text styles
  widgets/                   reusable UI pieces (cards, nav bar, tab bar, badges)
```

## Running

```bash
flutter pub get
flutter run
```

Team crests and the player photo are drawn in-app (gradient badges / icon
placeholders) rather than bundled as real club/player images.
