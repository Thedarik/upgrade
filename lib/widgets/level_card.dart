import 'package:flutter/material.dart';
import '../models/level_model.dart';
import '../theme/app_theme.dart';

class LevelCard extends StatelessWidget {
  final LevelModel level;
  final VoidCallback? onTap;

  const LevelCard({
    super.key,
    required this.level,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: level.isUnlocked ? onTap : null,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      gradient: level.isUnlocked
                          ? AppTheme.primaryGradient
                          : LinearGradient(
                              colors: [
                                Colors.grey.shade300,
                                Colors.grey.shade400,
                              ],
                            ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Daraja ${level.level}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  if (!level.isUnlocked)
                    const Icon(
                      Icons.lock,
                      color: Colors.grey,
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                level.title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                level.description,
                style: Theme.of(context).textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _buildStatItem(
                    context,
                    Icons.video_library,
                    '${level.completedVideos}/${level.totalVideos}',
                  ),
                  const SizedBox(width: 16),
                  _buildStatItem(
                    context,
                    Icons.quiz,
                    '${level.completedTests}/${level.totalTests}',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: level.progress,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation<Color>(
                  level.isUnlocked
                      ? AppTheme.primaryColor
                      : Colors.grey.shade400,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${(level.progress * 100).toInt()}% yakunlandi',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppTheme.textSecondary),
        const SizedBox(width: 4),
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}


