import 'package:learn_english/shared/extensions/build_context_ext.dart';
import 'package:learn_english/commons/app_images.dart';
import 'package:flutter/material.dart';
import '../../../../../../commons/app_colors.dart';
import '../../../../../../commons/app_themes.dart';
import '../../../../../../models/entities/vocabulary.dart';
import '../../../../../../service/tts_service.dart';
import '../../../../../../di/service_locator.dart';
import '../../../../../../repositories/user_progress_repository.dart';

class VocabularyCard extends StatefulWidget {
  final Vocabulary vocabulary;
  final VoidCallback onNext;

  const VocabularyCard({
    super.key,
    required this.vocabulary,
    required this.onNext,
  });

  @override
  State<VocabularyCard> createState() => _VocabularyCardState();
}

class _VocabularyCardState extends State<VocabularyCard> {
  final TtsService _ttsService = TtsService();
  final UserProgressRepository _progressRepository =
      getIt<UserProgressRepository>();
  bool _isSpeaking = false;
  bool _isSaved = false;
  bool _isSaving = false;

  @override
  void dispose() {
    _ttsService.stop();
    super.dispose();
  }

  /// Phát âm từ vựng
  Future<void> _speakWord() async {
    if (_isSpeaking) {
      await _ttsService.stop();
      setState(() => _isSpeaking = false);
      return;
    }

    setState(() => _isSpeaking = true);

    await _ttsService.speakChinese(
      pinyin: widget.vocabulary.pinyin,
      simplified: widget.vocabulary.simplified,
      word: widget.vocabulary.word,
    );

    // Reset state sau khi phát âm xong (delay 2s)
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _isSpeaking = false);
      }
    });
  }

  /// Save/Unsave vocabulary
  Future<void> _toggleSaveWord() async {
    if (_isSaving) return;

    setState(() => _isSaving = true);

    try {
      final vocabularyId = int.tryParse(widget.vocabulary.id);
      if (vocabularyId == null) {
        _showMessage('Invalid vocabulary ID', isError: true);
        return;
      }

      if (_isSaved) {
        // TODO: Implement unsave when we have savedId
        // For now, just toggle state
        setState(() => _isSaved = false);
        _showMessage('Removed from saved list', isError: false);
      } else {
        await _progressRepository.saveVocabulary(
          vocabularyId: vocabularyId,
          notes: null,
        );
        setState(() => _isSaved = true);
        _showMessage('Saved successfully!', isError: false);
      }
    } catch (e) {
      String errorMessage = e.toString();

      // Check if it's already saved error
      if (errorMessage.contains('already saved')) {
        setState(() => _isSaved = true);
        _showMessage('Already in your saved list', isError: false);
      } else if (errorMessage.contains('Unauthenticated') ||
          errorMessage.contains('Please login')) {
        _showMessage('Please login to save words', isError: true);
      } else {
        _showMessage(
          'Failed to save: ${errorMessage.replaceAll('Exception:', '').trim()}',
          isError: true,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  /// Show toast message
  void _showMessage(String message, {required bool isError}) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          // Image
          Image.network(
            widget.vocabulary.imageUrl!,
            height: 150,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return const SizedBox.shrink();
            },
          ),
          SizedBox(height: 20),
          // Word
          Text(
            widget.vocabulary.word,
            style: AppThemes.heading1.copyWith(
              fontSize: 36,
              fontWeight: AppThemes.bold,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 8),

          // Phonetic
          if (widget.vocabulary.phonetic != null)
            Text(
              widget.vocabulary.phonetic!,
              style: AppThemes.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),

          const SizedBox(height: 16),

          // Part of speech chip
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF4FC3F7),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              widget.vocabulary.meaning,
              style: AppThemes.bodySmall.copyWith(
                color: Colors.white,
                fontWeight: AppThemes.semiBold,
              ),
            ),
          ),

          const SizedBox(height: 30),

          // Action buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSaveButton(),
              const SizedBox(width: 20),
              // _buildActionButton(
              //   imagePath: AppImages.folderAdd,
              //   onTap: () {
              //     // TODO: Add to word list
              //   },
              //   tooltip: 'Add to list',
              // ),
              const SizedBox(width: 20),
              _buildActionButton(
                imagePath: _isSpeaking ? AppImages.stop : AppImages.volume,
                color: _isSpeaking ? const Color(0xFFE53935) : null,
                onTap: _speakWord,
                tooltip: _isSpeaking ? 'Stop' : 'Play audio',
              ),
            ],
          ),

          const SizedBox(height: 16),
          // Definition section
          if (widget.vocabulary.definition != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.definition,
                    style: AppThemes.bodyMedium.copyWith(
                      fontWeight: AppThemes.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.vocabulary.definition!,
                    style: AppThemes.bodyMedium.copyWith(
                      color: AppColors.textPrimary,
                      height: 1.5,
                    ),
                  ),

                ],
              ),
            ),

          if (widget.vocabulary.definition != null) const SizedBox(height: 20),

          // Related words
          if (widget.vocabulary.relatedWords != null &&
              widget.vocabulary.relatedWords!.isNotEmpty)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.vocabulary.relatedWords!.map((word) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0F7FA),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.touch_app,
                        size: 14,
                        color: Color(0xFF00BCD4),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        word,
                        style: AppThemes.bodySmall.copyWith(
                          color: const Color(0xFF00BCD4),
                          fontWeight: AppThemes.medium,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),


          // Example section
          if (widget.vocabulary.exampleSentence != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.chat_bubble_outline,
                        size: 18,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        context.l10n.example,
                        style: AppThemes.bodyMedium.copyWith(
                          fontWeight: AppThemes.semiBold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.vocabulary.exampleSentence!,
                    style: AppThemes.bodyMedium.copyWith(
                      color: AppColors.textPrimary,
                      height: 1.5,
                    ),
                  ),
                  if (widget.vocabulary.exampleTranslation != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      widget.vocabulary.exampleTranslation!,
                      style: AppThemes.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// Build save button with animation
  Widget _buildSaveButton() {
    return Tooltip(
      message: _isSaved ? 'Saved ✓' : 'Save word',
      child: InkWell(
        onTap: _toggleSaveWord,
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          width: 56,
          height: 56,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: _isSaved
                ? const Color(0xFFFF9800).withValues(alpha: 0.15)
                : Colors.grey.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: _isSaved
                ? Border.all(
                    color: const Color(0xFFFF9800).withValues(alpha: 0.5),
                    width: 2,
                  )
                : null,
          ),
          child: Center(
            child: _isSaving
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF4FC3F7),
                      ),
                    ),
                  )
                : TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: _isSaved ? 1.0 : 0.0),
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.elasticOut,
                    builder: (context, value, child) {
                      return Transform.scale(
                        scale: 0.85 + (0.3 * value),
                        child: Image.asset(
                          _isSaved ? AppImages.boxAdd : AppImages.boxAdd,
                          width: 28,
                          height: 28,
                          color: _isSaved
                              ? const Color(0xFFFF9800)
                              : AppColors.textPrimary,
                        ),
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String imagePath,
    required VoidCallback onTap,
    Color? color,
    String? tooltip,
  }) {
    return Tooltip(
      message: tooltip ?? '',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 56,
          height: 56,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color:
                color?.withValues(alpha: 0.1) ??
                Colors.grey.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Image.asset(
            imagePath,
            width: 24,
            height: 24,
            color: color ?? AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
