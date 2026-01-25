import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../commons/app_colors.dart';
import '../../../../../commons/app_themes.dart';
import '../../../../../models/entities/vocabulary.dart';
import '../../../../../service/tts_service.dart';
import 'widgets/vocabulary_card.dart';
import '../mode_selection_page.dart';
import 'bloc/vocal_review_cubit.dart';

class VocalReviewPage extends StatelessWidget {
  final String lessonTitle;
  final int lessonId;
  final List<Vocabulary>? vocabularies; // Optional vocabularies từ parent

  const VocalReviewPage({
    super.key,
    required this.lessonTitle,
    required this.lessonId,
    this.vocabularies,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VocalReviewCubit(vocabularies: vocabularies)
        ..loadVocabularies(lessonTitle, lessonId),
      child: _VocalReviewView(
        lessonTitle: lessonTitle,
        lessonId: lessonId,
        vocabularies: vocabularies,
      ),
    );
  }
}

class _VocalReviewView extends StatefulWidget {
  final String lessonTitle;
  final int lessonId;
  final List<Vocabulary>? vocabularies;

  const _VocalReviewView({
    required this.lessonTitle,
    required this.lessonId,
    this.vocabularies,
  });

  @override
  State<_VocalReviewView> createState() => _VocalReviewViewState();
}

class _VocalReviewViewState extends State<_VocalReviewView> {
  late VocalReviewCubit _cubit;
  late PageController _pageController;
  final TtsService _ttsService = TtsService();
  bool _isAutoPlaying = false;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<VocalReviewCubit>();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _ttsService.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VocalReviewCubit, VocalReviewState>(
      builder: (context, state) {
        if (state is VocalReviewInitial || state is VocalReviewLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is VocalReviewError) {
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(
              backgroundColor: Colors.red,
              title: const Text('Error'),
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red.shade300),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: AppThemes.bodyMedium.copyWith(color: AppColors.textSecondary),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Go Back'),
                  ),
                ],
              ),
            ),
          );
        }

        if (state is VocalReviewDisplaying) {
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: _buildAppBar(state),
            body: Column(
              children: [
                _buildProgressBar(state),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: state.vocabularies.length,
                    onPageChanged: (index) {
                      _cubit.goToPage(index);
                      
                      // Check if reached last page
                      if (index == state.vocabularies.length - 1) {
                        Future.delayed(const Duration(seconds: 2), () {
                          if (mounted) {
                            _navigateToModeSelection();
                          }
                        });
                      }
                    },
                    itemBuilder: (context, index) {
                      return VocabularyCard(
                        vocabulary: state.vocabularies[index],
                        onNext: () {
                          if (state.currentIndex < state.vocabularies.length - 1) {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          } else {
                            _navigateToModeSelection();
                          }
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        }

        if (state is VocalReviewCompleted) {
          // Auto navigate after completion
          Future.delayed(const Duration(milliseconds: 100), () {
            _navigateToModeSelection();
          });
          return const Scaffold(
            body: SizedBox.shrink(),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  PreferredSizeWidget _buildAppBar(VocalReviewDisplaying state) {
    return AppBar(
      backgroundColor: const Color(0xFF4FC3F7),
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: Text(
        widget.lessonTitle,
        style: AppThemes.bodyMedium.copyWith(
          color: Colors.white,
          fontWeight: AppThemes.semiBold,
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(
            _isAutoPlaying ? Icons.stop : Icons.play_arrow,
            color: Colors.white,
          ),
          onPressed: () => _toggleAutoPlay(state),
        ),
        IconButton(
          icon: const Icon(Icons.volume_up, color: Colors.white),
          onPressed: () => _speakCurrentWord(state),
        ),
      ],
    );
  }

  Widget _buildProgressBar(VocalReviewDisplaying state) {
    final progress = (state.currentIndex + 1) / state.vocabularies.length;
    
    return Container(
      color: const Color(0xFF4FC3F7),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.white.withValues(alpha: 0.3),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                minHeight: 8,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '${state.currentIndex + 1}/${state.vocabularies.length}',
            style: AppThemes.bodySmall.copyWith(
              color: Colors.white,
              fontWeight: AppThemes.semiBold,
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToModeSelection() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ModeSelectionPage(
          lessonTitle: widget.lessonTitle,
          lessonId: widget.lessonId,
          vocabularies: widget.vocabularies,
        ),
      ),
    );
  }

  /// Phát âm từ hiện tại
  Future<void> _speakCurrentWord(VocalReviewDisplaying state) async {
    final currentVocab = state.vocabularies[state.currentIndex];
    await _ttsService.speakChinese(
      pinyin: currentVocab.pinyin,
      simplified: currentVocab.simplified,
      word: currentVocab.word,
    );
  }

  /// Bật/tắt chế độ phát âm tự động
  Future<void> _toggleAutoPlay(VocalReviewDisplaying state) async {
    if (_isAutoPlaying) {
      setState(() => _isAutoPlaying = false);
      await _ttsService.stop();
      return;
    }

    setState(() => _isAutoPlaying = true);
    await _playAllWords(state);
  }

  /// Phát âm tất cả từ vựng tuần tự
  Future<void> _playAllWords(VocalReviewDisplaying state) async {
    for (int i = state.currentIndex; i < state.vocabularies.length; i++) {
      if (!_isAutoPlaying || !mounted) break;

      final vocab = state.vocabularies[i];
      
      // Chuyển đến trang này
      _pageController.animateToPage(
        i,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );

      // Đợi animation hoàn thành
      await Future.delayed(const Duration(milliseconds: 400));

      // Phát âm
      await _ttsService.speakChinese(
        pinyin: vocab.pinyin,
        simplified: vocab.simplified,
        word: vocab.word,
      );

      // Đợi phát âm xong và pause giữa các từ
      await Future.delayed(const Duration(seconds: 3));
    }

    if (mounted) {
      setState(() => _isAutoPlaying = false);
    }
  }
}
