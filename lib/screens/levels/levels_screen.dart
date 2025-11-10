import 'package:flutter/material.dart';
import '../../widgets/level_card.dart';
import '../../models/level_model.dart';

class LevelsScreen extends StatefulWidget {
  const LevelsScreen({super.key});

  @override
  State<LevelsScreen> createState() => _LevelsScreenState();
}

class _LevelsScreenState extends State<LevelsScreen> {
  // Mock data - backend bilan almashtiriladi
  final List<LevelModel> _levels = [
    LevelModel(
      level: 1,
      title: 'Boshlang\'ich daraja',
      description: 'Dasturlashning asosiy tushunchalari va algoritmlar',
      totalTests: 10,
      totalVideos: 3,
      completedTests: 2,
      completedVideos: 1,
      isUnlocked: true,
      isCompleted: false,
    ),
    LevelModel(
      level: 2,
      title: 'O\'rta daraja',
      description: 'O\'zgaruvchilar, ma\'lumot turlari va funksiyalar',
      totalTests: 15,
      totalVideos: 5,
      completedTests: 0,
      completedVideos: 0,
      isUnlocked: false,
      isCompleted: false,
    ),
    LevelModel(
      level: 3,
      title: 'Yuqori daraja',
      description: 'Murakkab algoritmlar va ma\'lumotlar strukturasi',
      totalTests: 20,
      totalVideos: 7,
      completedTests: 0,
      completedVideos: 0,
      isUnlocked: false,
      isCompleted: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Darajalar'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _levels.length,
        itemBuilder: (context, index) {
          return LevelCard(
            level: _levels[index],
            onTap: () {
              // TODO: Navigate to level detail
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Daraja ${_levels[index].level} tanlandi'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

