class TestModel {
  final String id;
  final String title;
  final String description;
  final int level;
  final List<QuestionModel> questions;
  final int timeLimit; // in minutes
  final int passingScore;
  final bool isCompleted;
  final int? userScore;
  final DateTime createdAt;

  TestModel({
    required this.id,
    required this.title,
    required this.description,
    required this.level,
    required this.questions,
    this.timeLimit = 30,
    this.passingScore = 85,
    this.isCompleted = false,
    this.userScore,
    required this.createdAt,
  });

  factory TestModel.fromJson(Map<String, dynamic> json) {
    return TestModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      level: json['level'] ?? 1,
      questions: (json['questions'] as List<dynamic>?)
              ?.map((q) => QuestionModel.fromJson(q))
              .toList() ??
          [],
      timeLimit: json['timeLimit'] ?? 30,
      passingScore: json['passingScore'] ?? 85,
      isCompleted: json['isCompleted'] ?? false,
      userScore: json['userScore'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'level': level,
      'questions': questions.map((q) => q.toJson()).toList(),
      'timeLimit': timeLimit,
      'passingScore': passingScore,
      'isCompleted': isCompleted,
      'userScore': userScore,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

class QuestionModel {
  final String id;
  final String question;
  final List<String> options;
  final int correctAnswerIndex;
  final String? explanation;

  QuestionModel({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
    this.explanation,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'] ?? '',
      question: json['question'] ?? '',
      options: List<String>.from(json['options'] ?? []),
      correctAnswerIndex: json['correctAnswerIndex'] ?? 0,
      explanation: json['explanation'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'options': options,
      'correctAnswerIndex': correctAnswerIndex,
      'explanation': explanation,
    };
  }
}


