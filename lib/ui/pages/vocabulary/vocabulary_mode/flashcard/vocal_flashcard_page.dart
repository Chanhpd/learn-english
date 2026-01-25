import 'package:learn_english/shared/utils/tts_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../../commons/app_colors.dart';
import '../../../../../commons/app_themes.dart';
import '../../../../../generated/l10n/app_localizations.dart';
import '../../../../../models/entities/vocabulary.dart';
import 'bloc/vocal_flashcard_cubit.dart';
import 'widgets/flashcard_widget.dart';
import '../mode_selection_page.dart';

class VocalFlashcardPage extends StatelessWidget {
  final String lessonTitle;
  final int lessonId;
  final List<Vocabulary>? vocabularies;

  const VocalFlashcardPage({
    super.key,
    required this.lessonTitle,
    required this.lessonId,
    this.vocabularies,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VocalFlashcardCubit(vocabularies: vocabularies)
        ..loadFlashcards(lessonTitle, lessonId),
      child: _VocalFlashcardView(
        lessonTitle: lessonTitle,
        lessonId: lessonId,
        vocabularies: vocabularies,
      ),
    );
  }
}

class _VocalFlashcardView extends StatefulWidget {
  final String lessonTitle;
  final int lessonId;
  final List<Vocabulary>? vocabularies;

  const _VocalFlashcardView({
    required this.lessonTitle,
    required this.lessonId,
    this.vocabularies,
  });

  @override
  State<_VocalFlashcardView> createState() => _VocalFlashcardViewState();
}

class _VocalFlashcardViewState extends State<_VocalFlashcardView> {
  late VocalFlashcardCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<VocalFlashcardCubit>();
    
    // Show mode selection dialog after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showModeSelectionDialog();
    });
  }

  void _showModeSelectionDialog() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.chooseFlashcardMode,
                style: AppThemes.heading3.copyWith(
                  fontWeight: AppThemes.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 24),
              
              // Word First Mode
              _buildModeOption(
                mode: FlashcardMode.wordFirst,
                icon: Icons.text_fields,
                title: l10n.wordFirstMode,
                description: l10n.displayEnglishFirst,
                color: const Color(0xFF00BCD4),
              ),
              
              const SizedBox(height: 16),
              
              // Meaning First Mode
              _buildModeOption(
                mode: FlashcardMode.meaningFirst,
                icon: Icons.translate,
                title: l10n.meaningFirstMode,
                description: l10n.displayVietnameseFirst,
                color: const Color(0xFF2196F3),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModeOption({
    required FlashcardMode mode,
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return InkWell(
      onTap: () {
        _cubit.startLearning(mode);
        context.pop();
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppThemes.bodyLarge.copyWith(
                      fontWeight: AppThemes.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: AppThemes.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: color,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VocalFlashcardCubit, VocalFlashcardState>(
      builder: (context, state) {
        if (state is VocalFlashcardInitial || state is VocalFlashcardLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is VocalFlashcardModeSelection) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is VocalFlashcardLearning) {
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: _buildAppBar(state),
            body: Column(
              children: [
                _buildProgressBar(state),
                Expanded(
                  child: FlashcardWidget(
                    flashcard: state.flashcards[state.currentIndex],
                    mode: state.mode,
                    onCorrect: () => _cubit.handleAnswer(true),
                    onWrong: () => _cubit.handleAnswer(false),
                  ),
                ),
              ],
            ),
          );
        }

        if (state is VocalFlashcardCompleted) {
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(
              backgroundColor: const Color(0xFF00BCD4),
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => ModeSelectionPage(
                        lessonTitle: widget.lessonTitle,
                        lessonId: widget.lessonId,
                        vocabularies: widget.vocabularies,
                      ),
                    ),
                  );
                },
              ),
              title: Text(
                widget.lessonTitle,
                style: AppThemes.bodyMedium.copyWith(
                  color: Colors.white,
                  fontWeight: AppThemes.semiBold,
                ),
              ),
            ),
            body: _buildCompletionScreen(state),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  PreferredSizeWidget _buildAppBar(VocalFlashcardLearning state) {
    return AppBar(
      backgroundColor: const Color(0xFF00BCD4),
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () {
          // Check if user has started answering
          if (state.answers.any((answer) => answer != null)) {
            _showExitConfirmDialog();
          } else {
            _cubit.backToModeSelection();
            _showModeSelectionDialog();
          }
        },
      ),
      title: Text(
        widget.lessonTitle,
        style: AppThemes.bodyMedium.copyWith(
          color: Colors.white,
          fontWeight: AppThemes.semiBold,
        ),
      ),
      actions: [
        // IconButton(
        //   icon: const Icon(Icons.play_arrow, color: Colors.white),
        //   onPressed: () {
        //     // TODO: Auto play mode
        //   },
        // ),
        IconButton(
          icon: const Icon(Icons.volume_up, color: Colors.white),
          onPressed: () async {
            // TODO: Toggle audio
            TtsServices().speak(
              state.flashcards[state.currentIndex].word
            );
          },
        ),
      ],
    );
  }

  Widget _buildProgressBar(VocalFlashcardLearning state) {
    return Container(
      color: const Color(0xFF00BCD4),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${state.currentIndex + 1}',
                  style: AppThemes.bodyMedium.copyWith(
                    color: Colors.white,
                    fontWeight: AppThemes.bold,
                  ),
                ),
              ),
              Text(
                '/ ${state.flashcards.length}',
                style: AppThemes.bodyMedium.copyWith(
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(state.flashcards.length, (index) {
              return Expanded(
                child: Container(
                  height: 4,
                  margin: EdgeInsets.only(
                    right: index < state.flashcards.length - 1 ? 4 : 0,
                  ),
                  decoration: BoxDecoration(
                    color: _getProgressColor(index, state),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Color _getProgressColor(int index, VocalFlashcardLearning state) {
    if (index > state.currentIndex) {
      return Colors.white.withValues(alpha: 0.3);
    } else if (index == state.currentIndex) {
      return Colors.white;
    } else {
      // Show correct/wrong color
      final answer = state.answers[index];
      if (answer == true) {
        return const Color(0xFF4CAF50); // Green for correct
      } else if (answer == false) {
        return const Color(0xFFE53935); // Red for wrong
      }
      return Colors.white;
    }
  }

  void _showExitConfirmDialog() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            l10n.exitLesson,
            style: AppThemes.heading3.copyWith(
              fontWeight: AppThemes.bold,
              color: AppColors.textPrimary,
            ),
          ),
          content: Text(
            l10n.exitLessonMessage,
            style: AppThemes.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                l10n.cancel,
                style: AppThemes.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                _cubit.backToModeSelection();
                _showModeSelectionDialog();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE53935),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                l10n.exit,
                style: AppThemes.bodyMedium.copyWith(
                  color: Colors.white,
                  fontWeight: AppThemes.semiBold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCompletionScreen(VocalFlashcardCompleted state) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFF4CAF50).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: Color(0xFF4CAF50),
                size: 60,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.completed,
              style: AppThemes.heading2.copyWith(
                fontWeight: AppThemes.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '${l10n.accuracy}: ${state.accuracy}%',
              style: AppThemes.heading3.copyWith(
                color: const Color(0xFF4CAF50),
                fontWeight: AppThemes.semiBold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${l10n.correct}: ${state.correctCount} | ${l10n.wrong}: ${state.wrongCount}',
              style: AppThemes.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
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
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  l10n.continueButton,
                  style: AppThemes.bodyLarge.copyWith(
                    color: Colors.white,
                    fontWeight: AppThemes.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  _cubit.restartLearning();
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF4CAF50)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  l10n.learnAgain,
                  style: AppThemes.bodyLarge.copyWith(
                    color: const Color(0xFF4CAF50),
                    fontWeight: AppThemes.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
