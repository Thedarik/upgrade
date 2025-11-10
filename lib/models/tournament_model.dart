class TournamentModel {
  final String id;
  final String title;
  final String description;
  final String? imageUrl;
  final DateTime startDate;
  final DateTime endDate;
  final int maxParticipants;
  final int currentParticipants;
  final bool isJoined;
  final List<PrizeModel> prizes;
  final TournamentStatus status;

  TournamentModel({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    required this.startDate,
    required this.endDate,
    required this.maxParticipants,
    this.currentParticipants = 0,
    this.isJoined = false,
    this.prizes = const [],
    this.status = TournamentStatus.upcoming,
  });

  factory TournamentModel.fromJson(Map<String, dynamic> json) {
    return TournamentModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'],
      startDate: json['startDate'] != null
          ? DateTime.parse(json['startDate'])
          : DateTime.now(),
      endDate: json['endDate'] != null
          ? DateTime.parse(json['endDate'])
          : DateTime.now(),
      maxParticipants: json['maxParticipants'] ?? 100,
      currentParticipants: json['currentParticipants'] ?? 0,
      isJoined: json['isJoined'] ?? false,
      prizes: (json['prizes'] as List<dynamic>?)
              ?.map((p) => PrizeModel.fromJson(p))
              .toList() ??
          [],
      status: TournamentStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
        orElse: () => TournamentStatus.upcoming,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'maxParticipants': maxParticipants,
      'currentParticipants': currentParticipants,
      'isJoined': isJoined,
      'prizes': prizes.map((p) => p.toJson()).toList(),
      'status': status.toString().split('.').last,
    };
  }
}

enum TournamentStatus {
  upcoming,
  ongoing,
  completed,
  cancelled,
}

class PrizeModel {
  final int position;
  final String prize;
  final String? description;

  PrizeModel({
    required this.position,
    required this.prize,
    this.description,
  });

  factory PrizeModel.fromJson(Map<String, dynamic> json) {
    return PrizeModel(
      position: json['position'] ?? 0,
      prize: json['prize'] ?? '',
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'position': position,
      'prize': prize,
      'description': description,
    };
  }
}


