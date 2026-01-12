import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/onboarding/presentation/screens/profile_setup_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/documents/presentation/screens/documents_screen.dart';
import '../../features/documents/presentation/screens/document_detail_screen.dart';
import '../../features/culture/presentation/screens/culture_screen.dart';
import '../../features/culture/presentation/screens/video_player_screen.dart';
import '../../features/salary/presentation/screens/salary_screen.dart';
import '../../features/mentors/presentation/screens/mentors_screen.dart';
import '../../features/mentors/presentation/screens/mentor_detail_screen.dart';
import '../../features/mentors/presentation/screens/book_session_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/premium/presentation/screens/premium_screen.dart';
import '../shell/main_shell.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/onboarding',
    debugLogDiagnostics: true,
    routes: [
      // Auth routes
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/profile-setup',
        name: 'profile-setup',
        builder: (context, state) => const ProfileSetupScreen(),
      ),
      
      // Main app shell with bottom navigation
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: '/',
            name: 'home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/documents',
            name: 'documents',
            builder: (context, state) => const DocumentsScreen(),
            routes: [
              GoRoute(
                path: ':documentId',
                name: 'document-detail',
                builder: (context, state) => DocumentDetailScreen(
                  documentId: state.pathParameters['documentId']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/culture',
            name: 'culture',
            builder: (context, state) => const CultureScreen(),
            routes: [
              GoRoute(
                path: 'video/:videoId',
                name: 'video-player',
                builder: (context, state) => VideoPlayerScreen(
                  videoId: state.pathParameters['videoId']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/salary',
            name: 'salary',
            builder: (context, state) => const SalaryScreen(),
          ),
          GoRoute(
            path: '/mentors',
            name: 'mentors',
            builder: (context, state) => const MentorsScreen(),
            routes: [
              GoRoute(
                path: ':mentorId',
                name: 'mentor-detail',
                builder: (context, state) => MentorDetailScreen(
                  mentorId: state.pathParameters['mentorId']!,
                ),
              ),
              GoRoute(
                path: ':mentorId/book',
                name: 'book-session',
                builder: (context, state) => BookSessionScreen(
                  mentorId: state.pathParameters['mentorId']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
      
      // Premium upgrade
      GoRoute(
        path: '/premium',
        name: 'premium',
        builder: (context, state) => const PremiumScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(state.uri.toString()),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
});
