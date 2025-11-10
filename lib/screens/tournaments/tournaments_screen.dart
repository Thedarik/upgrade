import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/tournament_model.dart';
import '../../widgets/tournament_card.dart';
import '../../theme/app_theme.dart';

class TournamentsScreen extends StatefulWidget {
  const TournamentsScreen({super.key});

  @override
  State<TournamentsScreen> createState() => _TournamentsScreenState();
}

class _TournamentsScreenState extends State<TournamentsScreen> {
  String _selectedFilter = 'Barchasi';

  // Mock data - backend bilan almashtiriladi
  final List<TournamentModel> _tournaments = [
    TournamentModel(
      id: '1',
      title: 'Yillik dasturlash musobaqasi',
      description: 'Barcha darajadagi o\'quvchilar uchun. Eng yaxshi natijalar uchun ajoyib mukofotlar!',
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
      description: 'Har hafta yangi challenge. Tezroq yeching, ko\'proq ball oling!',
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
      return _tournaments.where((t) => t.status == TournamentStatus.ongoing).toList();
    } else if (_selectedFilter == 'Yaqinda') {
      return _tournaments.where((t) => t.status == TournamentStatus.upcoming).toList();
    } else if (_selectedFilter == 'Yakunlangan') {
      return _tournaments.where((t) => t.status == TournamentStatus.completed).toList();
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
                          color: isSelected ? Colors.white : AppTheme.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList(),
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

