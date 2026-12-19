# tinh (ទិញ) — Flutter + BLoC starter

Design-ready skeleton: routes, empty cubits and pages, theme tokens and assets.
The logic is left as TODOs on purpose, so you write the BLoC code yourself.

## Stack

- **State:** `flutter_bloc` (Cubit first, Bloc only when you need events), `equatable`
- **Routing:** `go_router` (paths in `app_routes.dart`, router in `app_router.dart`)
- **UI:** `material_ui` (not the deprecated `flutter/material.dart`)
- **Language:** Flutter `gen-l10n` (`en`, `km`), files in `lib/l10n/`
- **Storage:** `shared_preferences` (settings), `flutter_secure_storage` (secrets)
- **Network:** `dio`

## Structure

```
tinh/
├── assets/
│   ├── fonts/                 # Plus Jakarta Sans + Noto Sans Khmer (in pubspec)
│   ├── icons/
│   │   ├── payment/           # khqr.svg, cash.svg, card.svg
│   │   └── ui/                # stroke icons (24 px)
│   └── images/
│       ├── banners/           # store.jpg, banner.jpg
│       ├── categories/        # phone, audio, fashion, home, beauty
│       └── products/          # earbuds, watch, lamp, backpack
├── design/
│   ├── screens.md             # screen ↔ module map, links to Figma
│   └── tokens.json            # colors, type, radius, spacing
├── lib/
│   ├── main.dart
│   ├── l10n/                  # app_en.arb, app_km.arb (+ generated app_localizations*.dart)
│   └── app/
│       ├── core/
│       │   ├── constants/     # app_assets.dart, api_constants.dart
│       │   ├── extensions/    # BuildContext helpers, one file per concern (context.colors, context.l10n, ...)
│       │   ├── theme/         # token definitions only: app_colors, app_text_styles, app_spacing, app_theme
│       │   └── utils/
│       ├── data/
│       │   ├── models/
│       │   ├── sources/       # api_service.dart, local_storage.dart
│       │   └── repositories/
│       ├── features/          # one folder per feature: cubit/ (cubit + state), page/ and optional widgets/
│       │   ├── welcome/  auth/  home/  category/  product_detail/  cart/
│       │   └── checkout/  order/  saved/  profile/  assistant/  settings/ (theme + language)
│       ├── routes/            # app_router.dart (GoRouter + BlocProvider), app_routes.dart, guards/
│       └── widgets/           # product_card, bottom_nav, primary_button, ...
└── pubspec.yaml
```

## Conventions

- `core/theme/` defines tokens only. Shortcuts on `BuildContext` (`context.colors`, `context.l10n`, ...) live in `core/extensions/`, one file per concern.
- Helpers used by a single feature stay in that feature's folder.

## Suggested build order

1. Theme + shared widgets (ProductCard, BottomNav, PrimaryButton).
2. Home → Category → Product with DummyJSON data.
3. Cart (app-level CartCubit provided above MaterialApp) + shared_preferences persistence.
4. Login + auth route guard, then your own API (phase 2).
5. Checkout, Order status, Saved, Profile, then tinh AI.

## Commands

```
flutter pub get
flutter gen-l10n      # after editing lib/l10n/*.arb
dart run build_runner build   # regenerate asset code (flutter_gen)
flutter analyze
flutter run
```
