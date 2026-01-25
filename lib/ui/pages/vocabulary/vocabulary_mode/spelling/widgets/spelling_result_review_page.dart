import 'package:flutter/material.dart';
import '../../../../../../commons/app_colors.dart';
import '../../../../../../commons/app_themes.dart';
import '../../../../../../generated/l10n/app_localizations.dart';
import '../../../../../../models/entities/vocabulary.dart';
import '../bloc/vocal_spelling_cubit.dart';

class SpellingResultReviewPage extends StatelessWidget {
  final List<Vocabulary> items;
  final List<SpellingResult> results;
  final String lessonTitle;

  const SpellingResultReviewPage({
    super.key,
    required this.items,
    required this.results,
    required this.lessonTitle,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: const Color(0xFF9C27B0),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          l10n.reviewResult,
          style: AppThemes.bodyMedium.copyWith(
            color: Colors.white,
            fontWeight: AppThemes.semiBold,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return _buildResultCard(context, items[index], results[index]);
        },
      ),
    );
  }

  Widget _buildResultCard(BuildContext context, Vocabulary item, SpellingResult result) {
    final l10n = AppLocalizations.of(context)!;
    final isCorrect = result.isCorrect;
    final statusColor = isCorrect ? const Color(0xFF4CAF50) : const Color(0xFFE53935);
    final statusText = isCorrect ? l10n.correctLabel : l10n.wrongLabel;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: statusColor.withValues(alpha: 0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with status
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isCorrect ? Icons.check_circle : Icons.cancel,
                      color: statusColor,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      statusText,
                      style: AppThemes.bodySmall.copyWith(
                        color: statusColor,
                        fontWeight: AppThemes.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.video_library, size: 20),
                    color: AppColors.textSecondary,
                    onPressed: () {
                      // TODO: Show video
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.public, size: 20),
                    color: AppColors.textSecondary,
                    onPressed: () {
                      // TODO: Show globe/translation
                    },
                  ),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Word in different status color box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.word,
                  style: AppThemes.heading3.copyWith(
                    color: statusColor,
                    fontWeight: AppThemes.bold,
                  ),
                ),
                const SizedBox(height: 8),
                if (item.phonetic != null)
                  Text(
                    item.phonetic!,
                    style: AppThemes.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
              ],
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Meaning section
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFA726),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.intermediate,
                        style: AppThemes.bodySmall.copyWith(
                          color: const Color(0xFFFFA726),
                          fontWeight: AppThemes.semiBold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.meaning,
                        style: AppThemes.bodyMedium.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Show user's wrong answer if incorrect
          if (!isCorrect) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEBEE),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.edit,
                    color: Color(0xFFE53935),
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    l10n.youEntered,
                    style: AppThemes.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    result.userAnswer.isEmpty ? l10n.empty : result.userAnswer,
                    style: AppThemes.bodyMedium.copyWith(
                      color: const Color(0xFFE53935),
                      fontWeight: AppThemes.semiBold,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
