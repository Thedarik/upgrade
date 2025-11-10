class RankingModel {
  final String userId;
  final String userName;
  final String? avatarUrl;
  final int level;
  final int points;
  final int rank;
  final int testsCompleted;
  final int videosWatched;

  RankingModel({
    required this.userId,
    required this.userName,
    this.avatarUrl,
    required this.level,
    required this.points,
    required this.rank,
    this.testsCompleted = 0,
    this.videosWatched = 0,
  });

  factory RankingModel.fromJson(Map<String, dynamic> json) {
    return RankingModel(
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? '',
      avatarUrl: json['avatarUrl'],
      level: json['level'] ?? 1,
      points: json['points'] ?? 0,
      rank: json['rank'] ?? 0,
      testsCompleted: json['testsCompleted'] ?? 0,
      videosWatched: json['videosWatched'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'userName': userName,
      'avatarUrl': avatarUrl,
      'level': level,
      'points': points,
      'rank': rank,
      'testsCompleted': testsCompleted,
      'videosWatched': videosWatched,
    };
  }
}


