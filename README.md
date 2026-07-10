# Random Quote Generator 🌟

A professional, production-ready Flutter mobile application built with Clean Architecture, Provider state management, and modern UI components.

## Features ✨

- **100+ Curated Quotes** across 9 categories (Motivation, Success, Life, etc.)
- **Beautiful Glassmorphic UI** with Material 3 design and smooth animations
- **Daily Quotes** and randomized discovery algorithm (no consecutive repeats)
- **Favorites System** with local storage persistence
- **Real-time Search** for authors, categories, and quote text
- **Themes** Support (Light Mode, Dark Mode, System Default)
- **Shake to Generate** support (using device accelerometer)
- **Interactive UI** with animated FAB, Snackbar, Lottie-style loaders, and more

## Tech Stack 🛠️

- **Framework**: Flutter (Dart)
- **State Management**: Provider
- **Local Storage**: Shared Preferences
- **Animations**: `animate_do`, `flutter_staggered_animations`
- **Fonts**: `google_fonts` (Poppins text theme)
- **Sensors**: `sensors_plus` (Shake detection)
- **Sharing**: `share_plus`

## Installation 🚀

1. Ensure you have Flutter SDK installed (version 3.11+).
2. Clone this repository or copy the source code.
3. Open a terminal in the project directory.
4. Run `flutter pub get` to install all dependencies.
5. Run `flutter run` to build and deploy the app to your emulator or physical device.

### Native Splash Screen & Icons

This project is configured to generate native splash screens and launcher icons automatically. To apply them, simply run:

```bash
dart run flutter_native_splash:create
dart run flutter_launcher_icons
```

*(Note: The app will run perfectly fine even if you skip this step, but it will use the default Flutter icons).*

## Architecture 🏛️

The project follows a clean architectural pattern:
- `/core`: App constants, strings, color themes, routing, and extensions.
- `/models`: Immutable data classes (QuoteModel).
- `/services`: Core business logic and data querying (QuoteService).
- `/providers`: State management driving the UI layer (QuoteProvider, ThemeProvider, FavoriteProvider).
- `/screens`: Full-screen widgets.
- `/widgets`: Reusable UI components (buttons, cards, loaders, empty states).

## Customization 🎨

You can easily add new quotes by editing `assets/quotes.json`. The app parses this file automatically on startup.
You can modify the colors by editing `lib/core/theme/app_colors.dart`.

---
*Made with ❤️ using Flutter*
