import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../commons/app_colors.dart';
import '../../../../commons/app_themes.dart';
import '../../../../models/entities/topic.dart';
import '../../../../utils/logger.dart';
import '../vocabulary_mode/review/vocal_review_page.dart';
import '../vocabulary_mode/flashcard/vocal_flashcard_page.dart';
import '../vocabulary_mode/spelling/vocal_spelling_page.dart';
import '../vocabulary_mode/question/vocal_question_page.dart';
import 'bloc/vocabulary_detail_list_cubit.dart';


class VocabularyDetailListPage extends StatefulWidget {
  final int? topicId; // New: topic ID from API
  final String? level; // Deprecated: kept for backward compatibility
  final String? levelCode; // New: HSK level code (HSK1, HSK2, etc.)
  final String title;
  final Color levelColor;

  const VocabularyDetailListPage({
    super.key,
    this.topicId,
    this.level,
    this.levelCode,
    required this.title,
    required this.levelColor,
  });

  @override
  State<VocabularyDetailListPage> createState() =>
      _VocabularyDetailListPageState();
}

class _VocabularyDetailListPageState extends State<VocabularyDetailListPage> {
  @override
  void initState() {
    super.initState();
    logger.i('[UI] VocabularyDetailListPage initState');
    logger.d('[UI] levelCode: ${widget.levelCode}');
    logger.d('[UI] topicId: ${widget.topicId}');
    logger.d('[UI] level: ${widget.level}');
    
    // Load topics by level code if provided (NEW API)
    if (widget.levelCode != null) {
      logger.i('[UI] Loading topics by levelCode: ${widget.levelCode}');
      context.read<VocabularyDetailListCubit>().loadTopicsByLevel(widget.levelCode!);
    }
    // Load vocabularies by topic ID if provided
    else if (widget.topicId != null) {
      logger.i('[UI] Loading vocabularies by topicId: ${widget.topicId}');
      context.read<VocabularyDetailListCubit>().loadVocabulariesByTopic(widget.topicId!);
    }
    // Fallback to old method for backward compatibility - should not be used
    else if (widget.level != null) {
      logger.w('[UI] Using deprecated level parameter, consider using levelCode instead');
      // Just show empty state or error since this path is deprecated
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocBuilder<VocabularyDetailListCubit, VocabularyDetailListState>(
        builder: (context, state) {
          logger.d('[UI] BlocBuilder state: ${state.runtimeType}');
          
          return CustomScrollView(
            slivers: [
              // Custom SliverAppBar with actions
              SliverAppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                pinned: false,
                floating: true,
                snap: true,
                flexibleSpace: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.surface,
                        AppColors.surface.withValues(alpha: 0.95),
                      ],
                    ),
                  ),
                ),
                leading: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.close,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    onPressed: () => context.pop(),
                  ),
                ),
                actions: [
                  Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.bookmark_border,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      onPressed: () {
                        // TODO: Add to bookmarks
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
              ),
              
              // Header as sliver
              SliverToBoxAdapter(
                child: _buildHeader(),
              ),
              
              // Content based on state
              if (state is VocabularyDetailListLoading)
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (state is VocabularyDetailListError)
                SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, size: 48, color: Colors.red),
                        const SizedBox(height: 16),
                        Text(state.message),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            if (widget.levelCode != null) {
                              context.read<VocabularyDetailListCubit>()
                                  .loadTopicsByLevel(widget.levelCode!);
                            } else if (widget.topicId != null) {
                              context.read<VocabularyDetailListCubit>()
                                  .loadVocabulariesByTopic(widget.topicId!);
                            }
                            // Removed deprecated loadLessons call
                          },
                          child: const Text('Thử lại'),
                        ),
                      ],
                    ),
                  ),
                )
              else if (state is VocabularyDetailListLoaded) ...[
                if (state.topics.isNotEmpty)
                  _buildTopicsListSliver(state.topics)
                else if (state.vocabularies.isNotEmpty)
                  _buildVocabularyListSliver(state.vocabularies, state.expandedItems)
                else if (state.lessons.isNotEmpty)
                  _buildLessonListSliver(state.lessons, state.expandedLessons)
                else
                  const SliverFillRemaining(
                    child: Center(child: Text('No data available')),
                  ),
              ]
              else
                const SliverToBoxAdapter(child: SizedBox.shrink()),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            widget.levelColor.withValues(alpha: 0.12),
            widget.levelColor.withValues(alpha: 0.05),
          ],
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
      child: Column(
        children: [
          // Level badge với shadow effect
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: widget.levelColor.withValues(alpha: 0.25),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: widget.levelColor,
                  width: 3,
                ),
              ),
              child: Center(
                child: widget.levelCode != null
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'HSK',
                            style: AppThemes.bodySmall.copyWith(
                              color: widget.levelColor,
                              fontWeight: AppThemes.semiBold,
                              fontSize: 14,
                              letterSpacing: 1,
                            ),
                          ),
                          Text(
                            widget.levelCode!.replaceAll('HSK', ''),
                            style: AppThemes.heading1.copyWith(
                              color: widget.levelColor,
                              fontWeight: AppThemes.bold,
                              fontSize: 36,
                              height: 1,
                            ),
                          ),
                        ],
                      )
                    : widget.level != null
                        ? Text(
                            widget.level!,
                            style: AppThemes.heading1.copyWith(
                              color: widget.levelColor,
                              fontWeight: AppThemes.bold,
                              fontSize: 32,
                            ),
                          )
                        : Icon(
                            Icons.school_outlined,
                            color: widget.levelColor,
                            size: 48,
                          ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Title
          Text(
            widget.title,
            style: AppThemes.heading2.copyWith(
              color: AppColors.textPrimary,
              fontWeight: AppThemes.bold,
              fontSize: 26,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),

          // Subtitle
          Text(
            widget.topicId != null
                ? 'Topic ${widget.topicId} Vocabulary'
                : widget.levelCode != null
                    ? '${widget.levelCode} Vocabulary'
                    : 'HSK ${widget.level} Vocabulary',
            style: AppThemes.bodyMedium.copyWith(
              color: AppColors.textSecondary,
              letterSpacing: 0.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  /// Build vocabulary list from API data as Sliver
  Widget _buildVocabularyListSliver(List<dynamic> vocabularies, Set<String> expandedItems) {
    return SliverPadding(
      padding: const EdgeInsets.all(AppThemes.spacing16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final vocab = vocabularies[index];
            return _buildVocabularyCard(vocab, expandedItems);
          },
          childCount: vocabularies.length,
        ),
      ),
    );
  }

  /// Build vocabulary card
  Widget _buildVocabularyCard(dynamic vocab, Set<String> expandedItems) {
    final isExpanded = expandedItems.contains(vocab.id);

    return Container(
      margin: const EdgeInsets.only(bottom: AppThemes.spacing12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppThemes.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            context.read<VocabularyDetailListCubit>().toggleItemExpansion(vocab.id);
          },
          borderRadius: BorderRadius.circular(AppThemes.radiusMedium),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppThemes.spacing16),
                child: Row(
                  children: [
                    // Word icon/character
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: widget.levelColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: widget.levelColor.withValues(alpha: 0.3),
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          vocab.word,
                          style: AppThemes.heading2.copyWith(
                            color: widget.levelColor,
                            fontWeight: AppThemes.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppThemes.spacing16),

                    // Word info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            vocab.word,
                            style: AppThemes.bodyLarge.copyWith(
                              fontWeight: AppThemes.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          if (vocab.pinyin != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              vocab.pinyin!,
                              style: AppThemes.bodyMedium.copyWith(
                                color: const Color(0xFF2196F3),
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                          if (vocab.meaningVi != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              vocab.meaningVi!,
                              style: AppThemes.bodySmall.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    // Actions
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (vocab.pronunciationAudio != null)
                          IconButton(
                            icon: const Icon(Icons.volume_up, size: 20),
                            color: AppColors.textSecondary,
                            onPressed: () {
                              // TODO: Play audio
                            },
                          ),
                        Icon(
                          isExpanded ? Icons.expand_less : Icons.chevron_right,
                          color: AppColors.textSecondary,
                          size: 20,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Expanded details
              if (isExpanded) _buildVocabularyDetails(vocab),
            ],
          ),
        ),
      ),
    );
  }

  /// Build expanded vocabulary details
  Widget _buildVocabularyDetails(dynamic vocab) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppThemes.spacing16,
        0,
        AppThemes.spacing16,
        AppThemes.spacing16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Divider
          Container(
            height: 1,
            color: Colors.grey.withValues(alpha: 0.2),
            margin: const EdgeInsets.only(bottom: AppThemes.spacing16),
          ),

          // Details
          if (vocab.partOfSpeech != null) ...[
            _buildDetailRow('Từ loại', vocab.partOfSpeech!),
            const SizedBox(height: 8),
          ],

          if (vocab.traditional != null && vocab.traditional != vocab.simplified) ...[
            _buildDetailRow('Phồn thể', vocab.traditional!),
            const SizedBox(height: 8),
          ],

          if (vocab.strokeCount != null) ...[
            _buildDetailRow('Số nét', vocab.strokeCount.toString()),
            const SizedBox(height: 8),
          ],

          if (vocab.radicalInfo != null) ...[
            _buildDetailRow('Bộ thủ', vocab.radicalInfo!),
            const SizedBox(height: 8),
          ],

          if (vocab.exampleSentence != null) ...[
            const SizedBox(height: 8),
            Text(
              'Ví dụ:',
              style: AppThemes.bodySmall.copyWith(
                fontWeight: AppThemes.semiBold,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              vocab.exampleSentence!,
              style: AppThemes.bodyMedium.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            if (vocab.exampleTranslation != null) ...[
              const SizedBox(height: 4),
              Text(
                vocab.exampleTranslation!,
                style: AppThemes.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ],

          // Level badge
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              Chip(
                label: Text(vocab.level),
                backgroundColor: widget.levelColor.withValues(alpha: 0.1),
                labelStyle: AppThemes.bodySmall.copyWith(
                  color: widget.levelColor,
                  fontWeight: AppThemes.medium,
                ),
              ),
              if (vocab.topic != null)
                Chip(
                  label: Text(vocab.topic!.name),
                  backgroundColor: Colors.grey.withValues(alpha: 0.1),
                  labelStyle: AppThemes.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  /// Helper to build detail row
  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            '$label:',
            style: AppThemes.bodySmall.copyWith(
              fontWeight: AppThemes.semiBold,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: AppThemes.bodyMedium.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  /// Build lesson list (deprecated - kept for backward compatibility) as Sliver
  Widget _buildLessonListSliver(List<LessonItem> lessons, Set<int> expandedLessons) {
    return SliverPadding(
      padding: const EdgeInsets.all(AppThemes.spacing16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            return _buildLessonCard(lessons[index], index, expandedLessons);
          },
          childCount: lessons.length,
        ),
      ),
    );
  }

  Widget _buildLessonCard(LessonItem lesson, int index, Set<int> expandedLessons) {
    final isExpanded = expandedLessons.contains(lesson.id);

    return Container(
      margin: const EdgeInsets.only(bottom: AppThemes.spacing12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppThemes.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            context.read<VocabularyDetailListCubit>().toggleItemExpansion(lesson.id.toString());
          },
          borderRadius: BorderRadius.circular(AppThemes.radiusMedium),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppThemes.spacing16),
                child: Row(
                  children: [
                    // Lesson number/status
                    _buildLessonIcon(lesson, index),
                    const SizedBox(width: AppThemes.spacing16),

                    // Lesson info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bài học ${lesson.id}',
                            style: AppThemes.bodySmall.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            lesson.title,
                            style: AppThemes.bodyMedium.copyWith(
                              fontWeight: AppThemes.semiBold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Action buttons
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.download_outlined, size: 20),
                          color: AppColors.textSecondary,
                          onPressed: () {
                            // TODO: Download lesson
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.bookmark_border, size: 20),
                          color: AppColors.textSecondary,
                          onPressed: () {
                            // TODO: Bookmark lesson
                          },
                        ),
                        Icon(
                          isExpanded ? Icons.expand_less : Icons.chevron_right,
                          color: AppColors.textSecondary,
                          size: 20,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Expanded learning modes
              if (isExpanded) _buildLearningModes(lesson),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLearningModes(LessonItem lesson) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppThemes.spacing16,
        0,
        AppThemes.spacing16,
        AppThemes.spacing16,
      ),
      child: Column(
        children: [
          // Divider
          Container(
            height: 1,
            color: Colors.grey.withValues(alpha: 0.2),
            margin: const EdgeInsets.only(bottom: AppThemes.spacing16),
          ),

          // Learning mode buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildLearningModeButton(
                icon: Icons.visibility_outlined,
                label: 'Review',
                color: const Color(0xFF2196F3),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VocalReviewPage(
                        lessonTitle: lesson.title,
                        lessonId: lesson.id,
                      ),
                    ),
                  );
                },
              ),
              _buildLearningModeButton(
                icon: Icons.replay_outlined,
                label: 'Flashcard',
                color: const Color(0xFF4CAF50),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => VocalFlashcardPage(
                        lessonTitle: lesson.title,
                        lessonId: lesson.id,
                      ),
                    ),
                  );
                },
              ),
              _buildLearningModeButton(
                icon: Icons.chat_bubble_outline,
                label: 'Spelling',
                color: const Color(0xFF9C27B0),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => VocalSpellingPage(
                        lessonTitle: lesson.title,
                        lessonId: lesson.id,
                      ),
                    ),
                  );
                },
              ),
              _buildLearningModeButton(
                icon: Icons.assignment_outlined,
                label: 'Quiz',
                color: const Color(0xFF9E9E9E),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => VocalQuestionPage(
                        lessonTitle: lesson.title,
                        lessonId: lesson.id,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLearningModeButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 70,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
                border: Border.all(
                  color: color.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
              child: Icon(
                icon,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: AppThemes.bodySmall.copyWith(
                color: color,
                fontWeight: AppThemes.medium,
                fontSize: 11,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildLessonIcon(LessonItem lesson, int index) {
    if (lesson.isCompleted) {
      // Completed lesson - show checkmark
      return Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: const Color(0xFF4CAF50).withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.check_circle,
          color: Color(0xFF4CAF50),
          size: 24,
        ),
      );
    } else if (index == 2) {
      // Current lesson - show progress indicator
      return Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: widget.levelColor.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 48,
              height: 48,
              child: CircularProgressIndicator(
                value: 0.5, // Mock progress
                strokeWidth: 3,
                backgroundColor: Colors.grey.withValues(alpha: 0.2),
                valueColor: AlwaysStoppedAnimation<Color>(widget.levelColor),
              ),
            ),
            Icon(
              Icons.play_circle_outline,
              color: widget.levelColor,
              size: 24,
            ),
          ],
        ),
      );
    } else {
      // Locked lesson
      return Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.grey.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.lock_outline,
          color: Colors.grey.withValues(alpha: 0.5),
          size: 24,
        ),
      );
    }
  }
  /// Build topics list widget as Sliver
  Widget _buildTopicsListSliver(List<Topic> topics) {
    return BlocBuilder<VocabularyDetailListCubit, VocabularyDetailListState>(
      builder: (context, state) {
        final expandedTopics = (state is VocabularyDetailListLoaded) 
            ? state.expandedTopics 
            : <int>{};
        
        return SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final topic = topics[index];
                final isExpanded = expandedTopics.contains(topic.topicId);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _buildTopicCard(topic, isExpanded),
                );
              },
              childCount: topics.length,
            ),
          ),
        );
      },
    );
  }

  /// Build individual topic card with expand/collapse functionality
  Widget _buildTopicCard(Topic topic, bool isExpanded) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isExpanded 
                ? widget.levelColor.withValues(alpha: 0.15)
                : Colors.black.withValues(alpha: 0.08),
            blurRadius: isExpanded ? 20 : 10,
            offset: Offset(0, isExpanded ? 8 : 4),
          ),
        ],
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              // Toggle expand/collapse to show 4 modes
              context.read<VocabularyDetailListCubit>().toggleTopicExpansion(topic.topicId);
            },
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Container(
              decoration: BoxDecoration(
                gradient: isExpanded
                    ? LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          widget.levelColor.withValues(alpha: 0.08),
                          widget.levelColor.withValues(alpha: 0.02),
                        ],
                      )
                    : null,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  // Topic icon/image with better styling
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          widget.levelColor.withValues(alpha: 0.2),
                          widget.levelColor.withValues(alpha: 0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: widget.levelColor.withValues(alpha: 0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: topic.imageUrl != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.network(
                              topic.imageUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Icon(Icons.book_outlined, color: widget.levelColor, size: 32),
                            ),
                          )
                        : Icon(Icons.book_outlined, color: widget.levelColor, size: 32),
                  ),
                  const SizedBox(width: 16),
                  // Topic info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          topic.name,
                          style: AppThemes.heading4.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: AppThemes.bold,
                            fontSize: 18,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          topic.nameZh!,
                          style: AppThemes.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                        if (topic.description.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(
                            topic.description,
                            style: AppThemes.bodySmall.copyWith(
                              color: AppColors.textSecondary.withValues(alpha: 0.8),
                              fontSize: 12,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Expand/collapse icon with animation
                  AnimatedRotation(
                    duration: const Duration(milliseconds: 300),
                    turns: isExpanded ? 0.5 : 0,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: widget.levelColor.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        color: widget.levelColor,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Show 4 learning modes when expanded
          if (isExpanded) ...[
            Container(
              height: 1,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    widget.levelColor.withValues(alpha: 0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            _buildTopicLearningModes(topic),
          ],
        ],
      ),
    );
  }

  /// Build 4 learning mode buttons for topic with smooth animation
  Widget _buildTopicLearningModes(Topic topic) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        child: Row(
          children: [
            Expanded(
              child: _buildModeButton(
                icon: Icons.visibility_outlined,
                label: 'Review',
                gradient: const LinearGradient(
                  colors: [Color(0xFF00BCD4), Color(0xFF0097A7)],
                ),
                onTap: () => _navigateToMode(topic, 'review'),
                delay: 0,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildModeButton(
                icon: Icons.style_outlined,
                label: 'Flashcard',
                gradient: const LinearGradient(
                  colors: [Color(0xFF4CAF50), Color(0xFF388E3C)],
                ),
                onTap: () => _navigateToMode(topic, 'flashcard'),
                delay: 100,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildModeButton(
                icon: Icons.edit_outlined,
                label: 'Spelling',
                gradient: const LinearGradient(
                  colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
                ),
                onTap: () => _navigateToMode(topic, 'spelling'),
                delay: 200,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildModeButton(
                icon: Icons.quiz_outlined,
                label: 'Quiz',
                gradient: const LinearGradient(
                  colors: [Color(0xFF9C27B0), Color(0xFF7B1FA2)],
                ),
                onTap: () => _navigateToMode(topic, 'question'),
                delay: 300,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build individual mode button with staggered animation
  Widget _buildModeButton({
    required IconData icon,
    required String label,
    required LinearGradient gradient,
    required VoidCallback onTap,
    int delay = 0,
  }) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 400 + delay),
      curve: Curves.easeOutBack,
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(
            opacity: value.clamp(0.0, 1.0),
            child: child,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: gradient.colors.map((c) => c.withValues(alpha: 0.1)).toList(),
          ),
          boxShadow: [
            BoxShadow(
              color: gradient.colors[0].withValues(alpha: 0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: gradient,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: gradient.colors[0].withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(icon, color: Colors.white, size: 22),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    label,
                    style: AppThemes.bodySmall.copyWith(
                      color: gradient.colors[0],
                      fontWeight: AppThemes.bold,
                      fontSize: 11,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Navigate to learning mode with vocabularies loaded
  Future<void> _navigateToMode(Topic topic, String mode) async {
    logger.i('[UI] Navigating to $mode mode for topic: ${topic.name}');
    
    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    try {
      // Load vocabularies từ API
      final cubit = context.read<VocabularyDetailListCubit>();
      await cubit.loadVocabulariesForMode(topic.topicId);
      
      // Close loading dialog
      if (mounted) Navigator.of(context).pop();

      // Get vocabularies from state
      final state = cubit.state;
      if (state is! VocabularyDetailListLoaded) {
        throw Exception('Failed to load vocabularies');
      }

      // Check if có vocabularies
      if (state.vocabularies.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Chưa có từ vựng cho chủ đề ${topic.name}'),
              backgroundColor: Colors.orange,
            ),
          );
        }
        return;
      }

      // Navigate to learning mode với vocabularies
      Widget page;
      switch (mode) {
        case 'review':
          page = VocalReviewPage(
            lessonTitle: topic.name,
            lessonId: topic.topicId,
            vocabularies: state.vocabularies,
          );
          break;
        case 'flashcard':
          page = VocalFlashcardPage(
            lessonTitle: topic.name,
            lessonId: topic.topicId,
            vocabularies: state.vocabularies,
          );
          break;
        case 'spelling':
          page = VocalSpellingPage(
            lessonTitle: topic.name,
            lessonId: topic.topicId,
            vocabularies: state.vocabularies,
          );
          break;
        case 'question':
          page = VocalQuestionPage(
            lessonTitle: topic.name,
            lessonId: topic.topicId,
            vocabularies: state.vocabularies,
          );
          break;
        default:
          logger.w('[UI] Unknown mode: $mode');
          return;
      }

      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      }
    } catch (e) {
      // Close loading dialog if still open
      if (mounted && Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }

      logger.e('[UI] Error loading vocabularies: $e');
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Lỗi: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
