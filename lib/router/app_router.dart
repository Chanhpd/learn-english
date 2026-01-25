import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../di/service_locator.dart';
import '../ui/pages/chat/bloc/chat_cubit.dart';
import '../ui/pages/quiz/quiz_hub_page.dart';
import '../ui/pages/vocabulary/vocabulary_cubit.dart' as legacy_vocab;
import '../ui/pages/splash/splash_pages.dart';
import '../ui/pages/main_navigation/main_navigation_page.dart';
import '../ui/pages/vocabulary/vocabulary_detail_list/vocabulary_detail_list_page.dart';
import '../ui/pages/vocabulary/vocabulary_level/vocabulary_level_page.dart';
import '../ui/pages/vocabulary/vocabulary_page.dart';
import '../ui/pages/saved_words/saved_words_page.dart';
import '../ui/pages/chat/chat_page.dart';
import '../ui/pages/chat/chat_history_page.dart';
import '../ui/pages/profile/profile_page.dart';

class AppRouter {
  // Private constructor to prevent direct instantiation
  AppRouter._();

  // Singleton instance
  static final AppRouter _instance = AppRouter._();

  // Factory constructor to return the singleton instance
  factory AppRouter() => _instance;

  // GoRouter configuration
  late final GoRouter router = GoRouter(
    debugLogDiagnostics: true,
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashPages()),
      GoRoute(
        path: '/main',
        builder: (context, state) => const MainNavigationPage(),
      ),

      GoRoute(
        path: '/vocabulary',
        builder: (context, state) => BlocProvider(
          create: (context) => getIt<legacy_vocab.VocabularyCubit>(),
          child: const VocabularyPage(),
        ),
        routes: [
          // Vocabulary Level Page
          GoRoute(
            path: 'level',
            builder: (context, state) => const VocabularyLevelPage(),
          ),

          // Saved Words Page - My saved vocabulary list
          GoRoute(
            path: 'saved',
            builder: (context, state) => const SavedWordsPage(),
          ),

          // Vocabulary Detail List - Chi tiết danh sách từ vựng theo level
          GoRoute(
            path: 'detail-list',
            builder: (context, state) {
              // Get levelCode from query parameters instead of extra
              final levelCode = state.uri.queryParameters['levelCode'];
              final title = state.uri.queryParameters['title'];
              final extra = state.extra as Map<String, dynamic>?;

              return VocabularyDetailListPage(
                levelCode: levelCode,
                level: extra?['level'],
                title: title ?? extra?['title'] ?? 'Vocabulary Level',
                levelColor: extra?['levelColor'] ?? Colors.blue,
              );
            },
          ),
        ],
      ),

      GoRoute(path: '/quiz', builder: (context, state) => const QuizHubPage()),
      
      // Chat routes - AI Tutor
      GoRoute(
        path: '/chat',
        builder: (context, state) => BlocProvider(
          create: (context) => getIt<ChatCubit>(param1: null),
          child: const ChatPage(),
        ),
        routes: [
          // Chat History Page
          GoRoute(
            path: 'history',
            builder: (context, state) => BlocProvider(
              create: (context) =>
                  getIt<ChatCubit>(param1: null)..loadChatHistory(),
              child: const ChatHistoryPage(),
            ),
          ),
        ],
      ),

      // Profile route
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfilePage(),
      ),
    ],

    // Custom error page
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Page Not Found')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('The page you are looking for does not exist.'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
}
