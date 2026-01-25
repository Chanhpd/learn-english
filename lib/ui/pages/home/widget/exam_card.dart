import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../commons/app_colors.dart';
import '../../../../commons/app_themes.dart';
import '../../../../shared/extensions/build_context_ext.dart';

class ExamCard extends StatelessWidget {
  const ExamCard({super.key});

  @override
  Widget build(BuildContext context) {
    final examTypes = [
      {
        'title': context.l10n.mockExam,
        'subtitle': context.l10n.practiceExamEnvironment,
        'route': '/quiz-hub/mock',
        'color': const Color(0xFFE3F2FD),
        'iconColor': const Color(0xFF42A5F5),
      },
      {
        'title': context.l10n.realMockExam,
        'subtitle': context.l10n.simulatedRealExamEnvironment,
        'route': '/quiz-hub/real-mock',
        'color': const Color(0xFFE8F5E9),
        'iconColor': const Color(0xFF66BB6A),
      },
      {
        'title': context.l10n.newChineseExams,
        'subtitle': context.l10n.latestExamFormat,
        'route': '/quiz-hub/hsk-levels',
        'color': const Color(0xFFFFF3E0),
        'iconColor': const Color(0xFFFFB74D),
      },
    ];

    return Container(
      padding: const EdgeInsets.all(AppThemes.spacing20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 2,
        ),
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
          // Header with title and view all button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.l10n.exam,
                style: AppThemes.heading2.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              GestureDetector(
                onTap: () => context.push('/quiz-hub'),
                child: Text(
                  context.l10n.viewAll,
                  style: AppThemes.bodyMedium.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppThemes.spacing16),
          // Exam list
          ...examTypes.asMap().entries.map((entry) {
            final index = entry.key;
            final exam = entry.value;
            final isLast = index == examTypes.length - 1;
            
            return Column(
              children: [
                _buildExamItem(
                  context: context,
                  title: exam['title'] as String,
                  subtitle: exam['subtitle'] as String,
                  backgroundColor: exam['color'] as Color,
                  iconColor: exam['iconColor'] as Color,
                  onTap: () => context.push(exam['route'] as String),
                ),
                if (!isLast) const SizedBox(height: AppThemes.spacing12),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildExamItem({
    required BuildContext context,
    required String title,
    required String subtitle,
    required Color backgroundColor,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppThemes.spacing16),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: iconColor.withValues(alpha: 0.3),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.menu_book_rounded,
                color: iconColor,
                size: 28,
              ),
            ),
            const SizedBox(width: AppThemes.spacing12),
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppThemes.bodyLarge.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppThemes.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            // Arrow icon
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.textSecondary.withValues(alpha: 0.6),
            ),
          ],
        ),
      ),
    );
  }
}
