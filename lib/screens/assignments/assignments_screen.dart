import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_theme.dart';

class AssignmentsScreen extends StatefulWidget {
  const AssignmentsScreen({super.key});

  @override
  State<AssignmentsScreen> createState() => _AssignmentsScreenState();
}

class _AssignmentsScreenState extends State<AssignmentsScreen> {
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
    final classes = _assignments.map((a) => a['class'] as String).toSet().toList();
    classes.insert(0, 'Barcha');
    return classes;
  }

  List<Map<String, dynamic>> get _filteredAssignments {
    if (_selectedClass == 'Barcha') {
      return _assignments;
    }
    return _assignments.where((a) => a['class'] == _selectedClass).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mashq va topshiriqlar'),
      ),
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
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        assignment['title'] as String,
                                        style: Theme.of(context).textTheme.titleMedium,
                                      ),
                                    ),
                                    if (isCompleted)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppTheme.successColor.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(8),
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
                                        color: AppTheme.primaryColor.withOpacity(0.1),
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
                                      style: Theme.of(context).textTheme.bodySmall,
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

  String _formatDate(DateTime date) {
    return '${date.day}.${date.month}.${date.year}';
  }
}

