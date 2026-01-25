import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../commons/app_colors.dart';
import '../../../commons/app_icons.dart';
import '../../../di/service_locator.dart';

// import '../../../features/exams/presentation/pages/all_exams_page.dart';
import '../../../shared/extensions/build_context_ext.dart';
import '../../../shared/widgets/icon/svg_icon.dart';
import '../home/home_page.dart';
import '../profile/profile_page.dart';
import '../quiz/quiz_hub_page.dart';
import '../vocabulary/vocabulary_cubit.dart' as legacy_vocab;
import '../vocabulary/vocabulary_page.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    BlocProvider(
      create: (context) => getIt<legacy_vocab.VocabularyCubit>(),
      child: const VocabularyPage(),
    ),
    const QuizHubPage(),
    const ProfilePage(),
  ];

  final List<String> _iconList = [
    AppIcons.home,
    AppIcons.learn,
    AppIcons.book,
    AppIcons.user,
  ];

  final List<String> _labelList = ['home', 'learn', 'exam', 'profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/chat');
        },
        backgroundColor: AppColors.primary,
        elevation: 8,
        child: const Icon(
          Icons.auto_awesome,
          color: AppColors.textOnPrimary,
          size: 28,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: AnimatedBottomNavigationBar.builder(
        itemCount: _iconList.length,
        tabBuilder: (int index, bool isActive) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgIcon(
                size: 24,
                color: isActive ? AppColors.primary : AppColors.textSecondary,
                assetPath: _iconList[index],
              ),
              const SizedBox(height: 4),
              Text(
                _getLocalizedLabel(context, _labelList[index]),
                style: TextStyle(
                  fontSize: 10,
                  color: isActive ? AppColors.primary : AppColors.textSecondary,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          );
        },
        activeIndex: _currentIndex,
        gapLocation: GapLocation.center,
        notchSmoothness: NotchSmoothness.verySmoothEdge,
        leftCornerRadius: 32,
        rightCornerRadius: 32,
        backgroundColor: AppColors.surface,
        splashColor: AppColors.primary.withValues(alpha: 0.1),
        splashSpeedInMilliseconds: 300,
        elevation: 8,
        shadow: const BoxShadow(
          color: AppColors.shadow,
          blurRadius: 10,
          offset: Offset(0, -2),
        ),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  String _getLocalizedLabel(BuildContext context, String labelKey) {
    switch (labelKey) {
      case 'home':
        return context.l10n.home;
      case 'learn':
        return 'Learn'; // Keep as "Learn"
      case 'exam':
        return 'Exam'; // Changed from "Practice" to "Exam"
      case 'profile':
        return context.l10n.profile;
      default:
        return labelKey;
    }
  }
}
