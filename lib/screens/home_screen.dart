import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/video_card.dart';
import '../widgets/banner_carousel.dart';
import '../widgets/tournament_card.dart';
import '../theme/app_theme.dart';
import '../models/video_model.dart';
import '../models/tournament_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const _HomeTab(),
    const _VideosTab(),
    const _AssignmentsTab(),
    const _TournamentsTab(),
    const _ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: AppTheme.textTertiary,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Asosiy'),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library),
            label: 'Video darslik',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'Mashq'),
          BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events),
            label: 'Turnir',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// Home Tab
class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.leaderboard, color: AppTheme.textPrimary),
          onPressed: () {
            context.push('/ranking');
          },
          tooltip: 'Reyting',
        ),
        title: const Text(
          'Online Ta\'lim',
          style: TextStyle(color: AppTheme.textPrimary),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_outlined,
              color: AppTheme.textPrimary,
            ),
            onPressed: () {
              // TODO: Notifications
            },
          ),
        ],
      ),
      body: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Banner Carousel
              BannerCarousel(),
              const SizedBox(height: 24),
              // Welcome Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Salom! 👋',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Bugun ham o\'rganamizmi?',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        _buildCompactStatCard(
                          context,
                          '1',
                          Icons.stacked_bar_chart,
                          'Daraja',
                        ),
                        const SizedBox(width: 8),
                        _buildCompactStatCard(context, '0', Icons.star, 'Ball'),
                        const SizedBox(width: 8),
                        _buildCompactStatCard(
                          context,
                          '-',
                          Icons.emoji_events,
                          'O\'rin',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Progress Ko'rsatkichi
              _buildProgressSection(context),
              const SizedBox(height: 24),
              // Davom Eting
              _buildContinueSection(context),
              const SizedBox(height: 24),
              // Yaqinlashayotganlar
              _buildUpcomingSection(context),
              const SizedBox(height: 24),
              // Rekomendatsiyalar
              _buildRecommendationsSection(context),
              const SizedBox(height: 24),
              // Recent Activity
              Text(
                'So\'nggi faoliyat',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              _buildRecentActivityCard(
                context,
                'Video darsni ko\'rish',
                'Dasturlash asoslari - 1-dars',
                Icons.play_circle_outline,
                '2 soat oldin',
              ),
              const SizedBox(height: 12),
              _buildRecentActivityCard(
                context,
                'Test yakunlandi',
                '1-daraja testi',
                Icons.quiz_outlined,
                '1 kun oldin',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompactStatCard(
    BuildContext context,
    String value,
    IconData icon,
    String label,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppTheme.primaryColor, size: 18),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary),
        ),
      ],
    );
  }

  // Progress Ko'rsatkichi
  Widget _buildProgressSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Joriy daraja',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                '1-daraja',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Progress',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '35%',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: 0.35,
                      backgroundColor: const Color(0xFFE5E7EB),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppTheme.primaryColor,
                      ),
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              Column(
                children: [
                  _buildProgressStat('3/10', Icons.video_library),
                  const SizedBox(height: 12),
                  _buildProgressStat('2/10', Icons.quiz),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressStat(String value, IconData icon) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppTheme.textSecondary),
        const SizedBox(width: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // Davom Eting
  Widget _buildContinueSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Davom eting', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.play_circle_outline,
                  color: AppTheme.primaryColor,
                  size: 30,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dasturlash asoslari - 2-dars',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '15:30 / 30:00',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: 0.5,
                      backgroundColor: const Color(0xFFE5E7EB),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppTheme.primaryColor,
                      ),
                      minHeight: 4,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(
                  Icons.play_arrow,
                  color: AppTheme.primaryColor,
                ),
                onPressed: () {
                  context.push('/video-detail');
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Yaqinlashayotganlar
  Widget _buildUpcomingSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Yaqinlashayotganlar',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            TextButton(
              onPressed: () {
                context.push('/assignments');
              },
              child: const Text('Barchasi'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.warningColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.assignment,
                  color: AppTheme.warningColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dasturlash asoslari - Topshiriq 1',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          size: 14,
                          color: AppTheme.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '3 kun qoldi',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppTheme.warningColor,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.arrow_forward_ios, size: 16),
                onPressed: () {
                  context.push('/assignment-detail');
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Rekomendatsiyalar
  Widget _buildRecommendationsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sizga tavsiya etiladi',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildRecommendationCard(
                context,
                'Keyingi video',
                'Dasturlash asoslari - 3-dars',
                Icons.video_library,
                AppTheme.primaryColor,
                () {
                  context.push('/video-detail');
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildRecommendationCard(
                context,
                'Keyingi test',
                '1-daraja testi',
                Icons.quiz,
                AppTheme.secondaryColor,
                () {
                  context.push('/test-detail');
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRecommendationCard(
    BuildContext context,
    String label,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(height: 8),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecentActivityCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    String time,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppTheme.primaryColor),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Text(time, style: Theme.of(context).textTheme.bodySmall),
      ),
    );
  }
}

// Videos Tab
class _VideosTab extends StatefulWidget {
  const _VideosTab();

  @override
  State<_VideosTab> createState() => _VideosTabState();
}

class _VideosTabState extends State<_VideosTab> {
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
    final filteredVideos = _videos
        .where((v) => v.level == _selectedLevel)
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Video darslik',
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
                          color: isSelected
                              ? Colors.white
                              : AppTheme.textPrimary,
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
                            context.push('/video-detail');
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

// Assignments Tab
class _AssignmentsTab extends StatefulWidget {
  const _AssignmentsTab();

  @override
  State<_AssignmentsTab> createState() => _AssignmentsTabState();
}

class _AssignmentsTabState extends State<_AssignmentsTab> {
  String _selectedClass = 'Barcha';

  // Mock data - backend bilan almashtiriladi
  final List<Map<String, dynamic>> _assignments = [
    {
      'id': '1',
      'title': 'Dasturlash asoslari - Topshiriq 1',
      'description': 'O\'zgaruvchilar va ma\'lumot turlari bo\'yicha topshiriq',
      'class': '1-sinf',
      'dueDate': DateTime.now().add(const Duration(days: 5)),
      'isCompleted': false,
      'score': null,
    },
    {
      'id': '2',
      'title': 'Dasturlash asoslari - Topshiriq 2',
      'description': 'Shartli operatorlar va sikllar bo\'yicha topshiriq',
      'class': '2-sinf',
      'dueDate': DateTime.now().add(const Duration(days: 10)),
      'isCompleted': true,
      'score': 95,
    },
    {
      'id': '3',
      'title': 'Dasturlash asoslari - Topshiriq 3',
      'description': 'Funksiyalar va obyektlar bo\'yicha topshiriq',
      'class': '1-sinf',
      'dueDate': DateTime.now().add(const Duration(days: 7)),
      'isCompleted': false,
      'score': null,
    },
  ];

  List<String> get _classes {
    final classes = _assignments
        .map((a) => a['class'] as String)
        .toSet()
        .toList();
    classes.insert(0, 'Barcha');
    return classes;
  }

  List<Map<String, dynamic>> get _filteredAssignments {
    if (_selectedClass == 'Barcha') {
      return _assignments;
    }
    return _assignments.where((a) => a['class'] == _selectedClass).toList();
  }

  String _formatDate(DateTime date) {
    return '${date.day}.${date.month}.${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mashq va topshiriqlar')),
      body: Column(
        children: [
          // Class Filter
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: _classes.map((classItem) {
                  final isSelected = _selectedClass == classItem;
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: FilterChip(
                      label: Text(classItem),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _selectedClass = classItem;
                        });
                      },
                      selectedColor: AppTheme.primaryColor,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : AppTheme.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          // Assignments List
          Expanded(
            child: _filteredAssignments.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.assignment_outlined,
                          size: 64,
                          color: AppTheme.textTertiary,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Topshiriqlar topilmadi',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredAssignments.length,
                    itemBuilder: (context, index) {
                      final assignment = _filteredAssignments[index];
                      final isCompleted = assignment['isCompleted'] as bool;
                      final dueDate = assignment['dueDate'] as DateTime;
                      final score = assignment['score'] as int?;

                      return Card(
                        margin: const EdgeInsets.only(bottom: 16),
                        child: InkWell(
                          onTap: () {
                            context.push('/assignment-detail');
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        assignment['title'] as String,
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleMedium,
                                      ),
                                    ),
                                    if (isCompleted)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppTheme.successColor
                                              .withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.check_circle,
                                              size: 16,
                                              color: AppTheme.successColor,
                                            ),
                                            const SizedBox(width: 4),
                                            if (score != null)
                                              Text(
                                                '$score%',
                                                style: TextStyle(
                                                  color: AppTheme.successColor,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 12,
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  assignment['description'] as String,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppTheme.primaryColor
                                            .withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        assignment['class'] as String,
                                        style: TextStyle(
                                          color: AppTheme.primaryColor,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Icon(
                                      Icons.calendar_today,
                                      size: 16,
                                      color: AppTheme.textSecondary,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Muddat: ${_formatDate(dueDate)}',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                                if (!isCompleted) ...[
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        context.push('/assignment-detail');
                                      },
                                      child: const Text('Bajarish'),
                                    ),
                                  ),
                                ],
                              ],
                            ),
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

// Tournaments Tab
class _TournamentsTab extends StatefulWidget {
  const _TournamentsTab();

  @override
  State<_TournamentsTab> createState() => _TournamentsTabState();
}

class _TournamentsTabState extends State<_TournamentsTab> {
  String _selectedFilter = 'Barchasi';

  // Mock data - backend bilan almashtiriladi
  final List<TournamentModel> _tournaments = [
    TournamentModel(
      id: '1',
      title: 'Yillik dasturlash musobaqasi',
      description:
          'Barcha darajadagi o\'quvchilar uchun. Eng yaxshi natijalar uchun ajoyib mukofotlar!',
      startDate: DateTime.now().add(const Duration(days: 5)),
      endDate: DateTime.now().add(const Duration(days: 15)),
      maxParticipants: 100,
      currentParticipants: 45,
      isJoined: false,
      status: TournamentStatus.upcoming,
      prizes: [
        PrizeModel(position: 1, prize: 'Premium kod 6 oy'),
        PrizeModel(position: 2, prize: 'Premium kod 3 oy'),
        PrizeModel(position: 3, prize: 'Premium kod 1 oy'),
      ],
    ),
    TournamentModel(
      id: '2',
      title: 'Oylik test musobaqasi',
      description: 'Eng yaxshi natijalar uchun mukofotlar va sertifikatlar',
      startDate: DateTime.now().subtract(const Duration(days: 2)),
      endDate: DateTime.now().add(const Duration(days: 8)),
      maxParticipants: 50,
      currentParticipants: 32,
      isJoined: true,
      status: TournamentStatus.ongoing,
      prizes: [
        PrizeModel(position: 1, prize: 'Premium kod 3 oy'),
        PrizeModel(position: 2, prize: 'Premium kod 1 oy'),
        PrizeModel(position: 3, prize: 'Sertifikat'),
      ],
    ),
    TournamentModel(
      id: '3',
      title: 'Haftalik dasturlash challenge',
      description:
          'Har hafta yangi challenge. Tezroq yeching, ko\'proq ball oling!',
      startDate: DateTime.now().add(const Duration(days: 2)),
      endDate: DateTime.now().add(const Duration(days: 9)),
      maxParticipants: 200,
      currentParticipants: 128,
      isJoined: false,
      status: TournamentStatus.upcoming,
      prizes: [
        PrizeModel(position: 1, prize: 'Premium kod 1 oy'),
        PrizeModel(position: 2, prize: 'Sertifikat'),
        PrizeModel(position: 3, prize: 'Badge'),
      ],
    ),
  ];

  List<TournamentModel> get _filteredTournaments {
    if (_selectedFilter == 'Barchasi') {
      return _tournaments;
    } else if (_selectedFilter == 'Jarayonda') {
      return _tournaments
          .where((t) => t.status == TournamentStatus.ongoing)
          .toList();
    } else if (_selectedFilter == 'Yaqinda') {
      return _tournaments
          .where((t) => t.status == TournamentStatus.upcoming)
          .toList();
    } else if (_selectedFilter == 'Yakunlangan') {
      return _tournaments
          .where((t) => t.status == TournamentStatus.completed)
          .toList();
    }
    return _tournaments;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Turnirlar',
          style: TextStyle(color: AppTheme.textPrimary),
        ),
      ),
      body: Container(
        color: Colors.white,
        child: Column(
          children: [
            // Filter Chips
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              color: Colors.white,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: ['Barchasi', 'Jarayonda', 'Yaqinda', 'Yakunlangan']
                      .map((filter) {
                        final isSelected = _selectedFilter == filter;
                        return Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: FilterChip(
                            label: Text(filter),
                            selected: isSelected,
                            onSelected: (selected) {
                              setState(() {
                                _selectedFilter = filter;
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
                              color: isSelected
                                  ? Colors.white
                                  : AppTheme.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        );
                      })
                      .toList(),
                ),
              ),
            ),
            // Tournaments List
            Expanded(
              child: _filteredTournaments.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.emoji_events_outlined,
                            size: 64,
                            color: AppTheme.textTertiary,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Turnirlar topilmadi',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: _filteredTournaments.length,
                      itemBuilder: (context, index) {
                        final tournament = _filteredTournaments[index];
                        return TournamentCard(
                          tournament: tournament,
                          onTap: () {
                            context.push('/tournament-detail');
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

// Profile Tab
class _ProfileTab extends StatelessWidget {
  const _ProfileTab();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Profil',
          style: TextStyle(color: AppTheme.textPrimary),
        ),
      ),
      body: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Header Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
                ),
                child: Column(
                  children: [
                    // Avatar
                    Stack(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                AppTheme.primaryColor,
                                AppTheme.secondaryColor,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: const Icon(
                            Icons.person,
                            size: 40,
                            color: Colors.white,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () {
                              // TODO: Edit profile
                            },
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                Icons.edit,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // User Info
                    Text(
                      'Foydalanuvchi',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'email@example.com',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Statistics Section
              Text(
                'Statistika',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildProfileStatCard(
                      context,
                      '1',
                      'Daraja',
                      Icons.trending_up,
                      AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildProfileStatCard(
                      context,
                      '1250',
                      'Ball',
                      Icons.star,
                      AppTheme.warningColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildProfileStatCard(
                      context,
                      '15',
                      'O\'rin',
                      Icons.leaderboard,
                      AppTheme.successColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Sozlamalar Section
              Text(
                'Sozlamalar',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildProfileMenuTile(
                context,
                'Profil sozlamalari',
                Icons.settings_outlined,
                'Hisob ma\'lumotlarini tahrirlash',
                () {
                  context.push('/profile');
                },
              ),
              const SizedBox(height: 12),
              _buildProfileMenuTile(
                context,
                'Premium kodlar',
                Icons.card_giftcard_outlined,
                'Premium kodlarni ko\'rish',
                () {
                  context.push('/promocodes');
                },
              ),
              const SizedBox(height: 12),
              _buildProfileMenuTile(
                context,
                'Reyting',
                Icons.leaderboard_outlined,
                'Umumiy reytingni ko\'rish',
                () {
                  context.push('/ranking');
                },
              ),
              const SizedBox(height: 12),
              _buildProfileMenuTile(
                context,
                'Mashq va topshiriqlar',
                Icons.assignment_outlined,
                'Barcha topshiriqlarni ko\'rish',
                () {
                  context.push('/assignments');
                },
              ),
              const SizedBox(height: 24),
              // Hisob Section
              Text(
                'Hisob',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildProfileMenuTile(
                context,
                'Chiqish',
                Icons.logout_outlined,
                'Hisobdan chiqish',
                () {
                  context.go('/login');
                },
                isDestructive: true,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileStatCard(
    BuildContext context,
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppTheme.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildProfileMenuTile(
    BuildContext context,
    String title,
    IconData icon,
    String subtitle,
    VoidCallback onTap, {
    bool isDestructive = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color:
                        (isDestructive
                                ? AppTheme.errorColor
                                : AppTheme.primaryColor)
                            .withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    color: isDestructive
                        ? AppTheme.errorColor
                        : AppTheme.primaryColor,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: isDestructive
                              ? AppTheme.errorColor
                              : AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.chevron_right,
                  color: AppTheme.textTertiary,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
