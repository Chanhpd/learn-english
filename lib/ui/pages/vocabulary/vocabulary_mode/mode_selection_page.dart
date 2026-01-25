import 'package:flutter/material.dart';
import '../../../../commons/app_colors.dart';
import '../../../../commons/app_images.dart';
import '../../../../commons/app_themes.dart';
import '../../../../generated/l10n/app_localizations.dart';
import '../../../../models/entities/vocabulary.dart';
import 'flashcard/vocal_flashcard_page.dart';
import 'spelling/vocal_spelling_page.dart';
import 'question/vocal_question_page.dart';

class ModeSelectionPage extends StatelessWidget {
  final String lessonTitle;
  final int lessonId;
  final List<Vocabulary>? vocabularies;

  const ModeSelectionPage({
    super.key,
    required this.lessonTitle,
    required this.lessonId,
    this.vocabularies,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          lessonTitle,
          style: AppThemes.bodyMedium.copyWith(
            color: AppColors.textPrimary,
            fontWeight: AppThemes.semiBold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Success badge
            _buildSuccessBadge(),

            const SizedBox(height: 30),

            // Success message
            Text(
              l10n.completedReview,
              style: AppThemes.bodyLarge.copyWith(
                fontWeight: AppThemes.semiBold,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 40),

            // Mode options with progress line
            _buildModeOption(
              context: context,
              icon: Icons.replay,
              label: l10n.reviewMode,
              iconColor: const Color(0xFF00BCD4),
              isCompleted: true,
              showLine: true,
              onTap: () {
                // Already completed
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.completedReviewMode)),
                );
              },
            ),

            _buildModeOption(
              context: context,
              icon: Icons.style,
              label: l10n.flashcardPractice,
              iconColor: const Color(0xFF4CAF50),
              isCompleted: false,
              isActive: true,
              showLine: true,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => VocalFlashcardPage(
                      lessonTitle: lessonTitle,
                      lessonId: lessonId,
                      vocabularies: vocabularies,
                    ),
                  ),
                );
              },
            ),

            _buildModeOption(
              context: context,
              icon: Icons.edit_outlined,
              label: l10n.spellingPractice,
              iconColor: const Color(0xFF2196F3),
              isCompleted: false,
              isActive: true,
              showLine: true,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => VocalSpellingPage(
                      lessonTitle: lessonTitle,
                      lessonId: lessonId,
                      vocabularies: vocabularies,
                    ),
                  ),
                );
              },
            ),

            _buildModeOption(
              context: context,
              icon: Icons.quiz_outlined,
              label: l10n.quizMode,
              iconColor: const Color(0xFF9E9E9E),
              isCompleted: false,
              isActive: true,
              showLine: false,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => VocalQuestionPage(
                      lessonTitle: lessonTitle,
                      lessonId: lessonId,
                      vocabularies: vocabularies,
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),

          ],
        ),
      ),
    );
  }

  Widget _buildSuccessBadge() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            const Color(0xFFFFF9E6),
            const Color(0xFFFFE082).withValues(alpha: 0.3),
          ],
        ),
      ),
      child: Image.asset(
        AppImages.badgeSuccess,
        fit: BoxFit.contain,
        width: 80,
      )
    );
  }

  Widget _buildModeOption({
    required BuildContext context,
    required IconData icon,
    required String label,
    required Color iconColor,
    required bool isCompleted,
    bool isActive = false,
    required bool showLine,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: isActive
                  ? const Color(0xFF4CAF50).withValues(alpha: 0.1)
                  : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isActive
                    ? const Color(0xFF4CAF50)
                    : Colors.grey.withValues(alpha: 0.2),
                width: isActive ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                // Icon with status
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? const Color(0xFF00BCD4).withValues(alpha: 0.1)
                            : Colors.grey.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isCompleted
                              ? const Color(0xFF00BCD4)
                              : Colors.grey.withValues(alpha: 0.3),
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        isCompleted ? Icons.check : icon,
                        color: isCompleted
                            ? const Color(0xFF00BCD4)
                            : iconColor.withValues(alpha: 0.5),
                        size: 24,
                      ),
                    ),

                    // Checkmark overlay for completed
                    if (isCompleted)
                      Positioned(
                        right: -2,
                        top: -2,
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: const BoxDecoration(
                            color: Color(0xFF00BCD4),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 14,
                          ),
                        ),
                      ),
                  ],
                ),

                const SizedBox(width: 16),

                // Label
                Expanded(
                  child: Text(
                    label,
                    style: AppThemes.bodyMedium.copyWith(
                      fontWeight: isActive ? AppThemes.bold : AppThemes.medium,
                      color: isCompleted || isActive
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                    ),
                  ),
                ),

                // Arrow
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: isActive
                      ? const Color(0xFF4CAF50)
                      : AppColors.textSecondary,
                ),
              ],
            ),
          ),
        ),

        // Progress line
        if (showLine)
          Container(
            width: 2,
            height: 30,
            margin: const EdgeInsets.only(left: 44),
            color: isCompleted
                ? const Color(0xFF00BCD4)
                : Colors.grey.withValues(alpha: 0.3),
          ),
      ],
    );
  }
}
