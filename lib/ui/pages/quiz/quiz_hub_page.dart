import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../commons/app_colors.dart';
import '../../../commons/app_themes.dart';
import '../../../shared/extensions/build_context_ext.dart';

class QuizHubPage extends StatelessWidget {
  const QuizHubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // App Bar
          _buildAppBar(context),

          // Content
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Quiz Categories
                _buildSectionTitle(context, context.l10n.quiz),
                const SizedBox(height: 16),
                _buildQuizGrid(context),

                const SizedBox(height: 32),

                // Exam Categories
                _buildSectionTitle(context, context.l10n.exam),
                const SizedBox(height: 16),
                _buildExamGrid(context),

                // // Statistics
                // _buildSectionTitle(context, context.l10n.yourProgress),
                // const SizedBox(height: 16),
                // _buildStatisticsCard(context),

                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 120,
      floating: false,
      pinned: true,
      backgroundColor: AppColors.primary,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          context.l10n.quizHub,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primary,
                AppColors.primary.withValues(alpha: 0.8),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: AppThemes.heading3.copyWith(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildQuizGrid(BuildContext context) {
    final readingQuiz = QuizTypeData(
      title: context.l10n.readingTests,
      subtitle: context.l10n.readingTestsDesc,
      icon: Icons.menu_book,
      color: const Color(0xFF06B6D4),
      gradient: [const Color(0xFF06B6D4), const Color(0xFF0891B2)],
      isComingSoon: false,
      onTap: () {
        context.push('/quiz-hub/reading');
      },
    );

    final listeningQuiz = QuizTypeData(
      title: context.l10n.listeningTests,
      subtitle: context.l10n.listeningTestsDesc,
      icon: Icons.headphones,
      color: const Color(0xFF8B5CF6),
      gradient: [const Color(0xFF8B5CF6), const Color(0xFFA78BFA)],
      isComingSoon: false,
      onTap: () {
        context.push('/quiz-hub/listening');
      },
    );

    return Column(
      children: [
        // Row with Reading and Listening
        Row(
          children: [
            Expanded(
              child: _buildSmallQuizCard(context, readingQuiz),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildSmallQuizCard(context, listeningQuiz),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSmallQuizCard(BuildContext context, QuizTypeData quiz) {
    return InkWell(
      onTap: quiz.onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.border.withValues(alpha: 0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: quiz.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  quiz.icon,
                  color: quiz.color,
                  size: 32,
                ),
              ),
              const Spacer(),
              // Title
              Text(
                quiz.title,
                style: AppThemes.bodyLarge.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              // Subtitle
              Text(
                quiz.subtitle,
                style: AppThemes.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              // Question count

              // Coming Soon Badge
              if (quiz.isComingSoon) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: quiz.color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    context.l10n.comingSoon,
                    style: AppThemes.bodySmall.copyWith(
                      color: quiz.color,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLargeQuizCard(BuildContext context, QuizTypeData quiz) {
    return InkWell(
      onTap: quiz.onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.border.withValues(alpha: 0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Icon
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: quiz.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  quiz.icon,
                  color: quiz.color,
                  size: 32,
                ),
              ),
              const SizedBox(width: 16),
              // Text content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      quiz.title,
                      style: AppThemes.bodyLarge.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      quiz.subtitle,
                      style: AppThemes.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),

                  ],
                ),
              ),
              // Coming Soon Badge
              if (quiz.isComingSoon)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: quiz.color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    context.l10n.comingSoon,
                    style: AppThemes.bodySmall.copyWith(
                      color: quiz.color,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExamGrid(BuildContext context) {
    final examTypes = [
      QuizTypeData(
        title: context.l10n.hskExams,
        subtitle: context.l10n.hskExamsDesc,
        icon: Icons.school,
        color: const Color(0xFFEC4899),
        gradient: [const Color(0xFFEC4899), const Color(0xFFF472B6)],
        isComingSoon: false,
        onTap: () {
          context.push('/quiz-hub/hsk-levels');
        },
      ),

      QuizTypeData(
        title: context.l10n.mockExams,
        subtitle: context.l10n.mockExamsDesc,
        icon: Icons.assignment,
        color: const Color(0xFFF59E0B),
        gradient: [const Color(0xFFF59E0B), const Color(0xFFFBBF24)],
        isComingSoon: false,
        onTap: () {
          context.push('/quiz-hub/mock');
        },
      ),

      QuizTypeData(
        title: context.l10n.realMockExams,
        subtitle: context.l10n.realMockExamsDesc,
        icon: Icons.workspace_premium,
        color: const Color(0xFF10B981),
        gradient: [const Color(0xFF10B981), const Color(0xFF34D399)],
        isComingSoon: false,
        onTap: () {
          context.push('/quiz-hub/real-mock');
        },
      ),

    ];

    return Column(
      children: examTypes.map((exam) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: _buildExamCard(context, exam),
      )).toList(),
    );
  }

  Widget _buildExamCard(BuildContext context, QuizTypeData exam) {
    return InkWell(
      onTap: exam.onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.border.withValues(alpha: 0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: exam.color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                exam.icon,
                color: exam.color,
                size: 32,
              ),
            ),
            const SizedBox(width: 16),
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exam.title,
                    style: AppThemes.bodyLarge.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    exam.subtitle,
                    style: AppThemes.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),

                ],
              ),
            ),
            // Arrow icon
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.textSecondary.withValues(alpha: 0.6),
            ),
            // Coming Soon Badge (if needed)
            if (exam.isComingSoon)
              Container(
                margin: const EdgeInsets.only(left: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: exam.color.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  context.l10n.comingSoon,
                  style: AppThemes.bodySmall.copyWith(
                    color: exam.color,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatisticsCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem(
                context,
                Icons.check_circle,
                '0',
                context.l10n.completed,
                const Color(0xFF5DA83C),
              ),
              Container(
                width: 1,
                height: 40,
                color: AppColors.border,
              ),
              _buildStatItem(
                context,
                Icons.star,
                '0',
                context.l10n.bestScore,
                const Color(0xFFFFB800),
              ),
              Container(
                width: 1,
                height: 40,
                color: AppColors.border,
              ),
              _buildStatItem(
                context,
                Icons.timer,
                '0',
                context.l10n.totalTime,
                const Color(0xFF006C9C),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    IconData icon,
    String value,
    String label,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 8),
        Text(
          value,
          style: AppThemes.heading3.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppThemes.bodySmall.copyWith(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class QuizTypeData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final List<Color> gradient;
  final bool isComingSoon;
  final VoidCallback onTap;

  QuizTypeData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.gradient,
    this.isComingSoon = false,
    required this.onTap,
  });
}
