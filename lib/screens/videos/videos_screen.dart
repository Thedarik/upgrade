import 'package:flutter/material.dart';
import '../../widgets/video_card.dart';
import '../../models/video_model.dart';
import '../../theme/app_theme.dart';

class VideosScreen extends StatefulWidget {
  const VideosScreen({super.key});

  @override
  State<VideosScreen> createState() => _VideosScreenState();
}

class _VideosScreenState extends State<VideosScreen> {
  int _selectedLevel = 1;

  // Mock data - backend bilan almashtiriladi
  final List<VideoModel> _videos = [
    VideoModel(
      id: '1',
      title: 'Dasturlash asoslari - 1-dars',
      description: 'Dasturlashning asosiy tushunchalari va algoritmlar',
      videoUrl: 'https://example.com/video1.mp4',
      level: 1,
      duration: 1800,
      isCompleted: false,
      createdAt: DateTime.now(),
    ),
    VideoModel(
      id: '2',
      title: 'Dasturlash asoslari - 2-dars',
      description: 'O\'zgaruvchilar va ma\'lumot turlari',
      videoUrl: 'https://example.com/video2.mp4',
      level: 1,
      duration: 2100,
      isCompleted: true,
      createdAt: DateTime.now(),
    ),
    VideoModel(
      id: '3',
      title: 'Dasturlash asoslari - 3-dars',
      description: 'Shartli operatorlar va sikllar',
      videoUrl: 'https://example.com/video3.mp4',
      level: 1,
      duration: 2400,
      isCompleted: false,
      createdAt: DateTime.now(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredVideos = _videos.where((v) => v.level == _selectedLevel).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Video darslar',
          style: TextStyle(color: AppTheme.textPrimary),
        ),
      ),
      body: Container(
        color: Colors.white,
        child: Column(
          children: [
            // Level Filter
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              color: Colors.white,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: List.generate(5, (index) {
                    final level = index + 1;
                    final isSelected = _selectedLevel == level;
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: FilterChip(
                        label: Text('Daraja $level'),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            _selectedLevel = level;
                          });
                        },
                        selectedColor: AppTheme.primaryColor,
                        backgroundColor: Colors.white,
                        side: BorderSide(
                          color: isSelected
                              ? AppTheme.primaryColor
                              : const Color(0xFFE5E7EB),
                          width: 1,
                        ),
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : AppTheme.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
            // Videos List
            Expanded(
              child: filteredVideos.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.video_library_outlined,
                            size: 64,
                            color: AppTheme.textTertiary,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Video darslar topilmadi',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: filteredVideos.length,
                      itemBuilder: (context, index) {
                        return VideoCard(
                          video: filteredVideos[index],
                          onTap: () {
                            // TODO: Navigate to video detail
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}


