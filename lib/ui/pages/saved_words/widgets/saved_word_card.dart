import 'package:flutter/material.dart';
import '../../../../commons/app_colors.dart';
import '../../../../commons/app_themes.dart';
import '../../../../models/entities/saved_vocabulary.dart';

class SavedWordCard extends StatefulWidget {
  final SavedVocabulary savedVocabulary;
  final VoidCallback onRemove;
  final VoidCallback onMarkReviewed;
  final Function(String notes) onUpdateNotes;

  const SavedWordCard({
    super.key,
    required this.savedVocabulary,
    required this.onRemove,
    required this.onMarkReviewed,
    required this.onUpdateNotes,
  });

  @override
  State<SavedWordCard> createState() => _SavedWordCardState();
}

class _SavedWordCardState extends State<SavedWordCard> {
  bool _isExpanded = false;
  final TextEditingController _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _notesController.text = widget.savedVocabulary.notes ?? '';
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  bool get _needsReview {
    if (widget.savedVocabulary.lastReviewedAt == null) return true;
    
    final lastReview = widget.savedVocabulary.lastReviewedAt!;
    final daysSinceReview = DateTime.now().difference(lastReview).inDays;
    return daysSinceReview >= 3;
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 300),
      builder: (context, value, child) {
        return Transform.scale(
          scale: 0.9 + (0.1 * value),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _needsReview
                ? Colors.orange.withValues(alpha: 0.3)
                : AppColors.border,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        // Chinese word
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.savedVocabulary.vocabulary.word,
                                style: AppThemes.heading3.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                widget.savedVocabulary.vocabulary.pinyin ?? '',
                                style: AppThemes.bodyMedium.copyWith(
                                  color: AppColors.textSecondary,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Badges and actions
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (_needsReview)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.orange.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: Colors.orange.withValues(alpha: 0.3),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.schedule,
                                      size: 14,
                                      color: Colors.orange[700],
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Review',
                                      style: AppThemes.bodySmall.copyWith(
                                        color: Colors.orange[700],
                                        fontWeight: FontWeight.bold,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            const SizedBox(height: 4),
                            Text(
                              'Reviewed ${widget.savedVocabulary.reviewCount}x',
                              style: AppThemes.bodySmall.copyWith(
                                color: AppColors.textSecondary,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Meaning
                    Text(
                      widget.savedVocabulary.vocabulary.meaning,
                      style: AppThemes.bodyMedium.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Topic badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF4A90E2).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${widget.savedVocabulary.vocabulary.level} • ${widget.savedVocabulary.vocabulary.topic?.name ?? 'General'}',
                        style: AppThemes.bodySmall.copyWith(
                          color: const Color(0xFF4A90E2),
                          fontWeight: FontWeight.w600,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Expand/Collapse indicator
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _isExpanded
                              ? Icons.expand_less
                              : Icons.expand_more,
                          color: AppColors.textSecondary,
                          size: 20,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Expanded content
            if (_isExpanded) ...[
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Example sentence
                    if (widget.savedVocabulary.vocabulary.exampleSentence !=
                        null) ...[
                      Text(
                        'Example:',
                        style: AppThemes.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.savedVocabulary.vocabulary.exampleSentence!,
                        style: AppThemes.bodyMedium.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      if (widget.savedVocabulary.vocabulary
                              .exampleTranslation !=
                          null) ...[
                        const SizedBox(height: 2),
                        Text(
                          widget
                              .savedVocabulary.vocabulary.exampleTranslation!,
                          style: AppThemes.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                    ],
                    // Notes section
                    Text(
                      'Personal Notes:',
                      style: AppThemes.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _notesController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Add your notes here...',
                        hintStyle: AppThemes.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: AppColors.border,
                          ),
                        ),
                        contentPadding: const EdgeInsets.all(12),
                      ),
                      onChanged: (value) {
                        // Auto-save after 1 second of inactivity
                        Future.delayed(const Duration(seconds: 1), () {
                          if (_notesController.text == value) {
                            widget.onUpdateNotes(value);
                          }
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    // Action buttons
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: widget.onMarkReviewed,
                            icon: const Icon(Icons.check_circle_outline,
                                size: 18),
                            label: const Text('Mark Reviewed'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.green,
                              side: BorderSide(
                                color: Colors.green.withValues(alpha: 0.5),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: widget.onRemove,
                            icon: const Icon(Icons.delete_outline, size: 18),
                            label: const Text('Remove'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.red,
                              side: BorderSide(
                                color: Colors.red.withValues(alpha: 0.5),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
