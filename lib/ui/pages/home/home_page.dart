import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:learn_english/ui/pages/home/widget/exam_card.dart';
import 'package:learn_english/ui/pages/home/widget/header_home_card.dart';
import 'package:learn_english/ui/pages/home/widget/streak_card.dart';
import 'package:learn_english/ui/pages/home/widget/stroke_practice_card.dart';
import 'package:learn_english/ui/pages/home/widget/welcome_home_card.dart';
import '../../../commons/app_colors.dart';
import '../../../commons/app_images.dart';
import '../../../commons/app_themes.dart';
import '../../../shared/extensions/build_context_ext.dart';
import '../../widgets/background/decoration_background.dart';
import 'bloc/home_cubit.dart';
import 'bloc/home_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: AppColors.error,
                action: SnackBarAction(
                  label: context.l10n.retry,
                  textColor: AppColors.textOnPrimary,
                  onPressed: () {
                    context.read<HomeCubit>().refreshData();
                  },
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            );
          }

          return Stack(
            children: [
              // Top dark cyan background with rounded bottom corners
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: DecorationBackground(),
              ),
              // Content
              RefreshIndicator(
                onRefresh: () async {
                  context.read<HomeCubit>().refreshData();
                },
                color: AppColors.primary,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(AppThemes.spacing16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HeaderHomeCard(),
                      const SizedBox(height: AppThemes.spacing8),
                      WelcomeHomeCard(),
                      const SizedBox(height: AppThemes.spacing16),
                      // Streak Card - daily check-in
                      const StreakCard(),
                      const SizedBox(height: AppThemes.spacing16),
                      _buildPracticeZone(context),
                      const SizedBox(height: AppThemes.spacing16),
                      // Stroke Practice Card with animation
                      const StrokePracticeCard(),
                      // Exam Card
                      const ExamCard(),
                      // _buildProgressOverview(context),
                      // const SizedBox(height: AppThemes.spacing24),
                      // _buildLearningCategories(context, state),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPracticeZone(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppThemes.spacing20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.practiceZone,
            style: AppThemes.heading3.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: AppThemes.spacing16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildPracticeItem(
                icon:  AppImages.character,
                label: context.l10n.characters,
                color: AppColors.primary,
                padding: 6,
                onTap: () => context.push('/vocabulary/character-detail-list'),
              ),
              _buildPracticeItem(
                icon:  AppImages.vocabulary,
                label: context.l10n.vocabulary,
                padding: 0,
                color: AppColors.primary,
                onTap: () => context.push('/vocabulary'),
              ),
              _buildPracticeItem(
                icon:  AppImages.character,
                label: context.l10n.quiz,
                color: AppColors.primary,
                onTap: () => context.push('/quiz-hub')
              ),
              _buildPracticeItem(
                icon:  AppImages.character,
                label: context.l10n.exam,
                color: AppColors.primary,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPracticeItem({
    required dynamic icon, // Changed to dynamic to support both String and IconData
    required String label,
    required Color color,
    double padding = 6,
    onTap,
    bool isIcon = false, // Flag to indicate if icon is IconData
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding:  EdgeInsets.all(padding),
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: color, width: 3),

            ),
            child: isIcon
                ? Icon(
                    icon as IconData,
                    color: color,
                    size: 32,
                  )
                : Image.asset(
                    icon as String,
                  ),
          ),
          const SizedBox(height: AppThemes.spacing8),
          Text(
            label,
            style: AppThemes.bodySmall.copyWith(
              color: AppColors.textPrimary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildLearningCategories(BuildContext context, HomeState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 16),
          child: Text(
            context.l10n.learningCategories,
            style: AppThemes.heading3.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
        // Row 1: Vocabulary and Grammar
        Row(
          children: [
            Expanded(
              child: _buildCategoryCard(
                context: context,
                title: context.l10n.vocabulary,
                subtitle: context.l10n.vocabularySubtitle,
                color: const Color(0xFFE3F2FD),
                icon: Icons.book_outlined,
                iconColor: const Color(0xFF1976D2),
                onTap: () => context.push('/vocabulary'),
              ),
            ),
            const SizedBox(width: AppThemes.spacing12),
            Expanded(
              child: _buildCategoryCard(
                context: context,
                title: context.l10n.grammar,
                subtitle: context.l10n.grammarSubtitle,
                color: const Color(0xFFF3E5F5),
                icon: Icons.auto_stories_outlined,
                iconColor: const Color(0xFF7B1FA2),
                onTap: () => context.push('/grammar'),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppThemes.spacing12),
        // Row 2: Pronunciation
        _buildCategoryCard(
          context: context,
          title: context.l10n.pronunciation,
          subtitle: context.l10n.pronunciationSubtitle,
          color: const Color(0xFFE8F5E8),
          icon: Icons.record_voice_over_outlined,
          iconColor: const Color(0xFF388E3C),
          isFullWidth: true,
          onTap: () => context.push('/pronunciation'),
        ),
        const SizedBox(height: AppThemes.spacing12),
        // Row 3: Expressions and Reading
        Row(
          children: [
            Expanded(
              child: _buildCategoryCard(
                context: context,
                title: context.l10n.expressions,
                subtitle: context.l10n.expressionsSubtitle,
                color: const Color(0xFFFFF3E0),
                icon: Icons.psychology_outlined,
                iconColor: const Color(0xFFF57C00),
                onTap: () => context.push('/expressions'),
              ),
            ),
            const SizedBox(width: AppThemes.spacing12),
            Expanded(
              child: _buildCategoryCard(
                context: context,
                title: context.l10n.reading,
                subtitle: context.l10n.readingSubtitle,
                color: const Color(0xFFE0F2F1),
                icon: Icons.menu_book_outlined,
                iconColor: const Color(0xFF00796B),
                onTap: () => context.push('/reading'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required Color color,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
    bool isFullWidth = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: isFullWidth ? double.infinity : null,
        padding: const EdgeInsets.all(AppThemes.spacing20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: isFullWidth
            ? Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(icon, size: 28, color: iconColor),
                  ),
                  const SizedBox(width: AppThemes.spacing16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppThemes.heading3.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: AppThemes.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: AppColors.textSecondary,
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(icon, size: 28, color: iconColor),
                  ),
                  const SizedBox(height: AppThemes.spacing12),
                  Text(
                    title,
                    style: AppThemes.heading3.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppThemes.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
