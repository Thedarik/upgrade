import 'package:flutter/material.dart';
import '../../models/ranking_model.dart';
import '../../theme/app_theme.dart';

class RankingScreen extends StatefulWidget {
  const RankingScreen({super.key});

  @override
  State<RankingScreen> createState() => _RankingScreenState();
}

class _RankingScreenState extends State<RankingScreen> {
  // Mock data - backend bilan almashtiriladi
  final List<RankingModel> _rankings = [
    RankingModel(
      userId: '1',
      userName: 'Ali Valiyev',
      level: 5,
      points: 2500,
      rank: 1,
      testsCompleted: 50,
      videosWatched: 30,
    ),
    RankingModel(
      userId: '2',
      userName: 'Vali Aliyev',
      level: 4,
      points: 2200,
      rank: 2,
      testsCompleted: 45,
      videosWatched: 25,
    ),
    RankingModel(
      userId: '3',
      userName: 'Hasan Hasanov',
      level: 4,
      points: 2000,
      rank: 3,
      testsCompleted: 40,
      videosWatched: 22,
    ),
    RankingModel(
      userId: '4',
      userName: 'Husan Husanov',
      level: 3,
      points: 1800,
      rank: 4,
      testsCompleted: 35,
      videosWatched: 20,
    ),
    RankingModel(
      userId: '5',
      userName: 'Siz',
      level: 1,
      points: 0,
      rank: 100,
      testsCompleted: 0,
      videosWatched: 0,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reyting'),
      ),
      body: Column(
        children: [
          // Top 3 Podium
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // 2nd Place
                if (_rankings.length > 1)
                  Expanded(
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.grey.shade300,
                          child: Text(
                            '2',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _rankings[1].userName,
                          style: Theme.of(context).textTheme.titleSmall,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${_rankings[1].points} ball',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(width: 8),
                // 1st Place
                if (_rankings.isNotEmpty)
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppTheme.warningColor,
                              width: 3,
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 35,
                            backgroundColor: AppTheme.warningColor,
                            child: const Icon(
                              Icons.emoji_events,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _rankings[0].userName,
                          style: Theme.of(context).textTheme.titleMedium,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${_rankings[0].points} ball',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 80,
                          decoration: BoxDecoration(
                            gradient: AppTheme.primaryGradient,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(width: 8),
                // 3rd Place
                if (_rankings.length > 2)
                  Expanded(
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: Colors.brown.shade300,
                          child: Text(
                            '3',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.brown.shade700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _rankings[2].userName,
                          style: Theme.of(context).textTheme.titleSmall,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${_rankings[2].points} ball',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.brown.shade300,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          // Rankings List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _rankings.length,
              itemBuilder: (context, index) {
                final ranking = _rankings[index];
                final isCurrentUser = ranking.userName == 'Siz';
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  color: isCurrentUser
                      ? AppTheme.primaryColor.withOpacity(0.1)
                      : null,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: isCurrentUser
                          ? AppTheme.primaryColor
                          : AppTheme.textTertiary,
                      child: Text(
                        '${ranking.rank}',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      ranking.userName,
                      style: TextStyle(
                        fontWeight: isCurrentUser
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    subtitle: Row(
                      children: [
                        Text('Daraja ${ranking.level}'),
                        const SizedBox(width: 8),
                        Text('•'),
                        const SizedBox(width: 8),
                        Text('${ranking.points} ball'),
                      ],
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (ranking.rank <= 3)
                          Icon(
                            Icons.emoji_events,
                            color: ranking.rank == 1
                                ? AppTheme.warningColor
                                : ranking.rank == 2
                                    ? Colors.grey.shade600
                                    : Colors.brown.shade400,
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


