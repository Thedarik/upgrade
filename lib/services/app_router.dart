import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/splash_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home_screen.dart';
import '../screens/videos/videos_screen.dart';
import '../screens/tests/tests_screen.dart';
import '../screens/levels/levels_screen.dart';
import '../screens/tournaments/tournaments_screen.dart';
import '../screens/ranking/ranking_screen.dart';
import '../screens/premium/promocodes_screen.dart';
import '../screens/assignments/assignments_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Parolni tiklash (keyinroq qo\'shiladi)')),
        ),
      ),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/videos',
        builder: (context, state) => const VideosScreen(),
      ),
      GoRoute(
        path: '/video-detail',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Video ko\'rish (keyinroq qo\'shiladi)')),
        ),
      ),
      GoRoute(path: '/tests', builder: (context, state) => const TestsScreen()),
      GoRoute(
        path: '/test-detail',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Test bajarish (keyinroq qo\'shiladi)')),
        ),
      ),
      GoRoute(
        path: '/test-result',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Test natijalari (keyinroq qo\'shiladi)')),
        ),
      ),
      GoRoute(
        path: '/levels',
        builder: (context, state) => const LevelsScreen(),
      ),
      GoRoute(
        path: '/level-detail',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Daraja batafsil (keyinroq qo\'shiladi)')),
        ),
      ),
      GoRoute(
        path: '/tournaments',
        builder: (context, state) => const TournamentsScreen(),
      ),
      GoRoute(
        path: '/tournament-detail',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Turnir batafsil (keyinroq qo\'shiladi)')),
        ),
      ),
      GoRoute(
        path: '/ranking',
        builder: (context, state) => const RankingScreen(),
      ),
      GoRoute(
        path: '/premium',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Premium (keyinroq qo\'shiladi)')),
        ),
      ),
      GoRoute(
        path: '/promocodes',
        builder: (context, state) => const PromocodesScreen(),
      ),
      GoRoute(
        path: '/assignments',
        builder: (context, state) => const AssignmentsScreen(),
      ),
      GoRoute(
        path: '/assignment-detail',
        builder: (context, state) => const Scaffold(
          body: Center(
            child: Text('Topshiriq bajarish (keyinroq qo\'shiladi)'),
          ),
        ),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => Scaffold(
          appBar: AppBar(title: const Text('Profil sozlamalari')),
          body: const Center(
            child: Text('Profil sozlamalari (keyinroq qo\'shiladi)'),
          ),
        ),
      ),
    ],
  );
}
