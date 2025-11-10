import '../constants/app_constants.dart';

class LevelModel {
  final int level;
  final String title;
  final String description;
  final int totalTests;
  final int totalVideos;
  final int completedTests;
  final int completedVideos;
  final bool isUnlocked;
  final bool isCompleted;
  final double progress;

  LevelModel({
    required this.level,
    required this.title,
    required this.description,
    required this.totalTests,
    required this.totalVideos,
    this.completedTests = 0,
    this.completedVideos = 0,
    this.isUnlocked = false,
    this.isCompleted = false,
    this.progress = 0.0,
  });

  factory LevelModel.fromJson(Map<String, dynamic> json) {
    final levelNum = json['level'] ?? 1;
    final config = AppConstants.levelConfigs[levelNum] ?? 
        const LevelConfig(tests: 10, videos: 3);
    
    final totalTests = json['totalTests'] ?? config.tests;
    final totalVideos = json['totalVideos'] ?? config.videos;
    final completedTests = json['completedTests'] ?? 0;
    final completedVideos = json['completedVideos'] ?? 0;
    final total = totalTests + totalVideos;
    final completed = completedTests + completedVideos;
    final progress = total > 0 ? completed / total : 0.0;

    return LevelModel(
      level: levelNum,
      title: json['title'] ?? 'Daraja $levelNum',
      description: json['description'] ?? '',
      totalTests: totalTests,
      totalVideos: totalVideos,
      completedTests: completedTests,
      completedVideos: completedVideos,
      isUnlocked: json['isUnlocked'] ?? false,
      isCompleted: json['isCompleted'] ?? false,
      progress: progress,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'level': level,
      'title': title,
      'description': description,
      'totalTests': totalTests,
      'totalVideos': totalVideos,
      'completedTests': completedTests,
      'completedVideos': completedVideos,
      'isUnlocked': isUnlocked,
      'isCompleted': isCompleted,
      'progress': progress,
    };
  }
}


