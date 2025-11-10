class AppConstants {
  // App Info
  static const String appName = 'Online Ta\'lim';
  static const String appVersion = '1.0.0';
  
  // API Endpoints (backend bilan ishlashda ishlatiladi)
  static const String baseUrl = 'https://api.example.com';
  
  // Shared Preferences Keys
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyUserId = 'user_id';
  static const String keyUserName = 'user_name';
  static const String keyUserEmail = 'user_email';
  static const String keyUserLevel = 'user_level';
  static const String keyUserPoints = 'user_points';
  
  // Test Settings
  static const int minPassingScore = 85;
  static const int premiumMinScore = 95;
  static const int totalQuestionsPerLevel = 10;
  
  // Level Settings
  static const Map<int, LevelConfig> levelConfigs = {
    1: LevelConfig(tests: 10, videos: 3),
    2: LevelConfig(tests: 15, videos: 5),
    3: LevelConfig(tests: 20, videos: 7),
    4: LevelConfig(tests: 25, videos: 9),
    5: LevelConfig(tests: 30, videos: 11),
  };
}

class LevelConfig {
  final int tests;
  final int videos;
  
  const LevelConfig({
    required this.tests,
    required this.videos,
  });
}


