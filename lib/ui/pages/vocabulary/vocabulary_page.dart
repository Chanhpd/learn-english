import 'package:learn_english/shared/extensions/build_context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../commons/app_colors.dart';
import '../../../commons/app_themes.dart';
import '../../../di/service_locator.dart';
import '../../widgets/background/decoration_background.dart';
import '../../widgets/buttons/back_button.dart';
import 'widgets/memorize_card.dart';
import 'vocabulary_cubit.dart';
import 'vocabulary_state.dart';
import '../../../models/entities/Word.dart';

// Temporary simplified vocabulary models for English learning
class VocabWord {
  final String word;
  final String definition;
  const VocabWord({required this.word, required this.definition});
}

class IVocabCategory {
  final String name;
  final List<VocabWord> preloadedWords;
  const IVocabCategory({required this.name, required this.preloadedWords});
}

/// Custom category implementation for flashcard words
class FlashcardVocabCategory implements IVocabCategory {
  @override
  final String name;
  
  @override
  final List<VocabWord> preloadedWords;
  
  const FlashcardVocabCategory({
    required this.name,
    required this.preloadedWords,
  });
  
  @override
  String get path => '';
  
  @override
  String get fullPath => '';
  
  @override
  int get wordCount => preloadedWords.length;
  
  @override
  bool get hasPreloadedWords => true;
}

class VocabularyPage extends StatelessWidget {
  const VocabularyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<VocabularyCubit>()..loadRandomVocabularies(count: 20),
      child: const _VocabularyPageContent(),
    );
  }
}

class _VocabularyPageContent extends StatefulWidget {
  const _VocabularyPageContent();

  @override
  State<_VocabularyPageContent> createState() => _VocabularyPageState();
}

class _VocabularyPageState extends State<_VocabularyPageContent>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late AnimationController _animationController;
  Animation<double>? _fadeAnimation;
  
  // Flashcard stats - will trigger rebuild when changed
  Map<FlashcardCategory, int> _flashcardStats = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _animationController.forward();
    _loadFlashcardStats();
  }
  
  /// Load flashcard statistics from storage
  void _loadFlashcardStats() {
    // final storageService = getIt<FlashcardStorageService>();
    setState(() {
      // _flashcardStats = storageService.getAllStats();
      _flashcardStats = {
        FlashcardCategory.favorite: 0,
        FlashcardCategory.remember: 0,
        FlashcardCategory.dontKnow: 0,
        FlashcardCategory.notSure: 0,
      };
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _animationController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed && mounted) {
      // Reload vocabulary and flashcard stats when app resumes
      context.read<VocabularyCubit>().loadRandomVocabularies(count: 20);
      _loadFlashcardStats();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Create animation if not initialized (hot reload safety)
    _fadeAnimation ??= CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      body: _fadeAnimation != null
          ? RefreshIndicator(
        onRefresh: () async {
          // Reload vocabulary categories and flashcard stats
          await context.read<VocabularyCubit>().loadRandomVocabularies(count: 20);
          _loadFlashcardStats();
        },
        child: FadeTransition(
          opacity: _fadeAnimation!,
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: DecorationBackground(),
              ),
              SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(), // Enable pull-to-refresh
                padding: const EdgeInsets.symmetric(
                  horizontal: AppThemes.spacing16,
                ),
                child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppBar(
                    backgroundColor: Colors.transparent,
                    title: Text(
                      context.l10n.vocabulary,
                      style: AppThemes.heading3.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                      ),
                    ),
                    centerTitle: true,
                    leading: BackAppButton(
                      onPressed: () {
                        if (context.canPop()) {
                          context.pop();
                        } else {
                          context.push('/main');
                        }
                      },
                    ),
                  ),
                  // const SizedBox(height: AppThemes.spacing12),
                  // My List and Daily Vocabulary Section
                  // _buildQuickAccessSection(),
                  const SizedBox(height: AppThemes.spacing24),
                  
                  // Flashcard Memory Card
                  _buildMemorizeCard(),
                  const SizedBox(height: AppThemes.spacing24),
                  
                  // HSK Vocabulary Levels - Horizontal Scrollable Grid
                  BlocBuilder<VocabularyCubit, VocabularyState>(
                    builder: (context, state) {
                      if (state is VocabularyLoaded) {
                        return _buildHSKLevelsSection(
                          context,
                          state.words,
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                  // Categories Grid
                  _buildCategoriesGrid(context),
                  const SizedBox(height: AppThemes.spacing24),


                  const SizedBox(height: AppThemes.spacing24),
                ],
              ),
            ),
          ],
        ),
      ),
    )
          : const Center(child: CircularProgressIndicator()),
    );
  }


  Widget _buildQuickAccessSection() {
    return Row(
      children: [
        Expanded(child: _buildMyListCard()),
        const SizedBox(width: AppThemes.spacing12),
        Expanded(child: _buildDailyVocabularyCard()),
      ],
    );
  }

  Widget _buildMyListCard() {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFFFB74D).withValues(alpha: 0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFB74D).withValues(alpha: 0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () {
            context.push('/vocabulary/saved');
          },
          borderRadius: BorderRadius.circular(20),
          splashColor: const Color(0xFFFFB74D).withValues(alpha: 0.1),
          child: Padding(
            padding: const EdgeInsets.all(AppThemes.spacing16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF3E0),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.bookmark_rounded,
                    color: Color(0xFFFF9800),
                    size: 24,
                  ),
                ),
                const Spacer(),
                Text(
                  context.l10n.myList,
                  style: AppThemes.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  context.l10n.savedWords(28),
                  style: AppThemes.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDailyVocabularyCard() {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF66BB6A).withValues(alpha: 0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF66BB6A).withValues(alpha: 0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () {
            // TODO: Navigate to daily vocabulary
          },
          borderRadius: BorderRadius.circular(20),
          splashColor: const Color(0xFF66BB6A).withValues(alpha: 0.1),
          child: Padding(
            padding: const EdgeInsets.all(AppThemes.spacing16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.today_outlined,
                    color: Color(0xFF388E3C),
                    size: 24,
                  ),
                ),
                const Spacer(),
                Text(
                  context.l10n.dailyVocabulary,
                  style: AppThemes.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  context.l10n.newWords(10),
                  style: AppThemes.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHSKLevelsSection(
      BuildContext context,
      dynamic data,
      ) {
    // Simplified version - TODO: implement properly with actual data
    return const SizedBox.shrink();
  }

  /// Build Memorize Card showing flashcard statistics
  Widget _buildMemorizeCard() {
    return MemorizeCard(
      favoriteCount: _flashcardStats[FlashcardCategory.favorite] ?? 0,
      rememberCount: _flashcardStats[FlashcardCategory.remember] ?? 0,
      dontKnowCount: _flashcardStats[FlashcardCategory.dontKnow] ?? 0,
      notSureCount: _flashcardStats[FlashcardCategory.notSure] ?? 0,
      onCategoryTap: (category) => _navigateToVocabDetail(context, category),
    );
  }

  Widget _buildCategoriesGrid(BuildContext context) {
    final categories = [
      VocabularyCategory(
        title: context.l10n.basedOnLevel,
        lessonCount: 6,
        color: const Color(0xFFE8F4FF),
        iconColor: const Color(0xFF4A90E2),
        icon: Icons.signal_cellular_4_bar,
        badges: ['HSK1', 'HSK2', 'HSK3', 'HSK4'],
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE8F4FF), Color(0xFFD0E8FF)],
        ),
        onTap: () {
          context.push('/vocabulary/learning', extra: {'level': 1});
        },
      ),
      VocabularyCategory(
        title: 'TOCFL',
        lessonCount: 5,
        color: const Color(0xFFE8FFE8),
        iconColor: const Color(0xFF2E7D32),
        icon: Icons.school_outlined,
        badges: ['L1', 'L2', 'L3', 'L4', 'L5'],
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE8FFE8), Color(0xFFC8E6C9)],
        ),
        onTap: () {
          context.push('/vocabulary/tocfl', extra: {'level': 1});
        },
      ),

      VocabularyCategory(
        title: context.l10n.levelTest,
        lessonCount: 28,
        color: const Color(0xFFFFF0E8),
        iconColor: const Color(0xFFE89F3C),
        icon: Icons.quiz_outlined,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFF0E8), Color(0xFFFFE5D0)],
        ),
        onTap: () {
          context.push('/vocabulary/level');
        },
      ),

    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppThemes.spacing12,
        mainAxisSpacing: AppThemes.spacing12,
        childAspectRatio: 0.85,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return _buildCategoryCard(categories[index], index);
      },
    );
  }

  Widget _buildCategoryCard(VocabularyCategory category, int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 400 + (index * 100)),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        return Transform.scale(scale: value, child: child);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: category.iconColor.withValues(alpha: 0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: category.iconColor.withValues(alpha: 0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            onTap: () {
              // TODO: Navigate to category detail
              // context.go('/a');
              if (category.onTap != null) {
                category.onTap!();
              }
            },
            borderRadius: BorderRadius.circular(20),
            splashColor: category.iconColor.withValues(alpha: 0.1),
            highlightColor: category.iconColor.withValues(alpha: 0.05),
            child: Container(
              padding: const EdgeInsets.all(AppThemes.spacing16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon container with animation
                  Hero(
                    tag: 'category_icon_${category.title}',
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: category.color,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        category.icon,
                        color: category.iconColor,
                        size: 28,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppThemes.spacing12),

                  // Title
                  Expanded(
                    child: Text(
                      category.title,
                      style: AppThemes.bodyMedium.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppColors.textPrimary,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: AppThemes.spacing8),

                  // Lesson count with icon
                  Text(
                    context.l10n.lessons(category.lessonCount),
                    style: AppThemes.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),

                  if (category.badges != null) ...[
                    const SizedBox(height: AppThemes.spacing8),
                    Wrap(
                      spacing: AppThemes.spacing4,
                      runSpacing: AppThemes.spacing4,
                      children: category.badges!
                          .map(
                            (badge) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppThemes.spacing8,
                            vertical: AppThemes.spacing4,
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                category.iconColor.withValues(alpha: 0.8),
                                category.iconColor,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: category.iconColor.withValues(
                                  alpha: 0.3,
                                ),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            badge,
                            style: AppThemes.bodySmall.copyWith(
                              color: Colors.white,
                              fontWeight: AppThemes.bold,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      )
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );

  }

  String _getCategoryName(FlashcardCategory category) {
    switch (category) {
      case FlashcardCategory.favorite:
        return 'Favorite';
      case FlashcardCategory.remember:
        return 'Remember';
      case FlashcardCategory.dontKnow:
        return "Don't Know";
      case FlashcardCategory.notSure:
        return 'Not Sure';
    }
  }
  void _navigateToVocabDetail(
      BuildContext context,
      FlashcardCategory category,
      ) {
    // TODO: Implement flashcard category navigation when storage service is ready
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Flashcard category: ${_getCategoryName(category)} - Coming soon'),
        duration: const Duration(seconds: 2),
      ),
    );
    return;
  }

  Map<String, Color> _getColorForCategory(dynamic category) {
    // Color scheme based on level number
    final colorSchemes = [
      // HSK 1 - Red
      {
        'background': const Color(0xFFFFEBEE),
        'icon': const Color(0xFFE53935),
        'gradient': const Color(0xFFFFCDD2),
      },
      // HSK 2 - Blue
      {
        'background': const Color(0xFFE3F2FD),
        'icon': const Color(0xFF1E88E5),
        'gradient': const Color(0xFFBBDEFB),
      },
      // HSK 3 - Green
      {
        'background': const Color(0xFFE8F5E9),
        'icon': const Color(0xFF43A047),
        'gradient': const Color(0xFFC8E6C9),
      },
      // HSK 4 - Orange
      {
        'background': const Color(0xFFFFF3E0),
        'icon': const Color(0xFFFB8C00),
        'gradient': const Color(0xFFFFE0B2),
      },
      // HSK 5 - Pink
      {
        'background': const Color(0xFFFCE4EC),
        'icon': const Color(0xFFD81B60),
        'gradient': const Color(0xFFF8BBD0),
      },
      // HSK 6 - Purple
      {
        'background': const Color(0xFFF3E5F5),
        'icon': const Color(0xFF8E24AA),
        'gradient': const Color(0xFFE1BEE7),
      },
      // TOCFL 1 - Cyan
      {
        'background': const Color(0xFFE0F7FA),
        'icon': const Color(0xFF00ACC1),
        'gradient': const Color(0xFFB2EBF2),
      },
      // TOCFL 2 - Amber
      {
        'background': const Color(0xFFFFF8E1),
        'icon': const Color(0xFFFFB300),
        'gradient': const Color(0xFFFFECB3),
      },
      // TOCFL 3 - Deep Purple
      {
        'background': const Color(0xFFEDE7F6),
        'icon': const Color(0xFF5E35B1),
        'gradient': const Color(0xFFD1C4E9),
      },
      // TOCFL 4 - Teal
      {
        'background': const Color(0xFFE0F2F1),
        'icon': const Color(0xFF00897B),
        'gradient': const Color(0xFFB2DFDB),
      },
    ];

    // Use level-1 as index, wrap around if exceeds
    final index = (category.level - 1) % colorSchemes.length;
    return colorSchemes[index];
  }
}

class VocabularyCategory {
  final String title;
  final int lessonCount;
  final Color color;
  final Color iconColor;
  final IconData icon;
  final List<String>? badges;
  final LinearGradient? gradient;
  final VoidCallback? onTap;

  const VocabularyCategory({
    required this.title,
    required this.lessonCount,
    required this.color,
    required this.iconColor,
    required this.icon,
    this.badges,
    this.gradient,
    this.onTap,
  });
}

class HSKLevel {
  final String level;
  final int levelNumber;
  final int wordCount;
  final Color color;
  final Color iconColor;
  final LinearGradient gradient;
  final String categoryPath;
  final dynamic category;

  const HSKLevel({
    required this.level,
    required this.levelNumber,
    required this.wordCount,
    required this.color,
    required this.iconColor,
    required this.gradient,
    required this.categoryPath,
    required this.category,
  });
}