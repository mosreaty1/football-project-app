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

## Prebuilt APK

A release build is checked in at `releases/striq-release.apk` for quick
sideloading onto an Android device (enable "Install from unknown sources"
first). It's signed with the default Android debug certificate, which is
fine for sideloading/testing but not for a Play Store release — set up a
proper release signing config before publishing. Rebuild it yourself with:

```bash
flutter build apk --release
```

Team crests and the player photo are drawn in-app (gradient badges / icon
placeholders) rather than bundled as real club/player images.
