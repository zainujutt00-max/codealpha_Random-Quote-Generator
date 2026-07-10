// lib/core/constants/app_constants.dart
// Central place for all app-wide constants.

/// Shared Preferences keys
class SPKeys {
  SPKeys._();
  static const String darkMode = 'dark_mode';
  static const String themeMode = 'theme_mode'; // 0=system,1=light,2=dark
  static const String fontSize = 'font_size';
  static const String animationsEnabled = 'animations_enabled';
  static const String favoriteIds = 'favorite_ids';
  static const String lastQuoteId = 'last_quote_id';
  static const String isFirstLaunch = 'is_first_launch';
  static const String quoteCounter = 'quote_counter';
  static const String recentlyViewed = 'recently_viewed';
}

/// Quote categories
class AppCategories {
  AppCategories._();
  static const List<String> all = [
    'All',
    'Motivation',
    'Success',
    'Life',
    'Education',
    'Love',
    'Friendship',
    'Business',
    'Technology',
    'Happiness',
  ];

  static const List<String> withoutAll = [
    'Motivation',
    'Success',
    'Life',
    'Education',
    'Love',
    'Friendship',
    'Business',
    'Technology',
    'Happiness',
  ];
}

/// App metadata
class AppMeta {
  AppMeta._();
  static const String appName = 'Random Quote Generator';
  static const String version = '1.0.0';
  static const String developerName = 'Zain Ujutt';
  static const String developerEmail = 'zainujutt00@gmail.com';
  static const String githubUrl = 'https://github.com/zainujutt00-max';
  static const String linkedinUrl = 'https://linkedin.com/in/zainujutt';
  static const String privacyPolicyUrl = 'https://example.com/privacy';
  static const String termsUrl = 'https://example.com/terms';
}

/// Font size options
class FontSizes {
  FontSizes._();
  static const double small = 0.85;
  static const double medium = 1.0;
  static const double large = 1.15;
  static const double extraLarge = 1.3;
}
