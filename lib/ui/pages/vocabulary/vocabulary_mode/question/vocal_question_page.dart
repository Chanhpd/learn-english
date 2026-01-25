import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../commons/app_colors.dart';
import '../../../../../commons/app_themes.dart';
import '../../../../../generated/l10n/app_localizations.dart';
import '../../../../../models/entities/vocabulary.dart';
import '../mode_selection_page.dart';
import 'widgets/question_result_page.dart';
import 'bloc/vocal_question_cubit.dart';
import 'dart:math' as math;

class VocalQuestionPage extends StatelessWidget {
  final String lessonTitle;
  final int lessonId;
  final List<Vocabulary>? vocabularies;

  const VocalQuestionPage({
    super.key,
    required this.lessonTitle,
    required this.lessonId,
    this.vocabularies,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VocalQuestionCubit(vocabularies: vocabularies)
        ..loadQuestions(lessonTitle, lessonId),
      child: _VocalQuestionView(
        lessonTitle: lessonTitle,
        lessonId: lessonId,
        vocabularies: vocabularies,
      ),
    );
  }
}

class _VocalQuestionView extends StatefulWidget {
  final String lessonTitle;
  final int lessonId;
  final List<Vocabulary>? vocabularies;

  const _VocalQuestionView({
    required this.lessonTitle,
    required this.lessonId,
    this.vocabularies,
  });

  @override
  State<_VocalQuestionView> createState() => _VocalQuestionViewState();
}

class _VocalQuestionViewState extends State<_VocalQuestionView>
    with TickerProviderStateMixin {
  late VocalQuestionCubit _cubit;
  late AnimationController _bubbleController;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<VocalQuestionCubit>();
    _bubbleController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _bubbleController.dispose();
    super.dispose();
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
                Navigator.of(context).pop();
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

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VocalQuestionCubit, VocalQuestionState>(
      builder: (context, state) {
        if (state is VocalQuestionInitial || state is VocalQuestionLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is VocalQuestionAnswering) {
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: _buildAppBar(state),
            body: Column(
              children: [
                _buildProgressBar(state),
                Expanded(
                  child: KeyedSubtree(
                    key: ValueKey(state.currentIndex),
                    child: _buildQuestionContent(state),
                  ),
                ),
              ],
            ),
          );
        }

        if (state is VocalQuestionCompleted) {
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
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
                  color: AppColors.textPrimary,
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

  PreferredSizeWidget _buildAppBar(VocalQuestionAnswering state) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
        onPressed: () {
          if (state.results.any((r) => r.userAnswer.isNotEmpty)) {
            _showExitConfirmDialog();
          } else {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => ModeSelectionPage(
                  lessonTitle: widget.lessonTitle,
                  lessonId: widget.lessonId,
                  vocabularies: widget.vocabularies,
                ),
              ),
            );
          }
        },
      ),
      title: Text(
        widget.lessonTitle,
        style: AppThemes.bodyMedium.copyWith(
          color: AppColors.textPrimary,
          fontWeight: AppThemes.semiBold,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.menu, color: AppColors.textPrimary),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildProgressBar(VocalQuestionAnswering state) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: LinearProgressIndicator(
          value: (state.currentIndex + 1) / state.questions.length,
          backgroundColor: AppColors.textSecondary.withValues(alpha: 0.2),
          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4CAF50)),
          minHeight: 8,
        ),
      ),
    );
  }

  Widget _buildQuestionContent(VocalQuestionAnswering state) {
    final question = state.questions[state.currentIndex];

    switch (question.type) {
      case QuestionType.fillInBlank:
        return _buildFillInBlankQuestion(question, state);
    }
  }

  Widget _buildFillInBlankQuestion(
      QuestionData question, VocalQuestionAnswering state) {
    final l10n = AppLocalizations.of(context)!;
    final sentencesList = question.sentences;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Text(
            l10n.fillInBlankInstruction,
            style: AppThemes.bodyLarge.copyWith(
              color: AppColors.textPrimary,
              fontWeight: AppThemes.semiBold,
            ),
          ),
          const SizedBox(height: 24),
          
          ...sentencesList.asMap().entries.map((entry) {
            final index = entry.key;
            final sentence = entry.value;
            return Column(
              children: [
                _buildSentenceWithBlank(sentence, index, state),
                if (index < sentencesList.length - 1) const SizedBox(height: 16),
              ],
            );
          }),
          
          const SizedBox(height: 32),
          
          ...question.options.map((option) => _buildOptionButton(option, question.correctAnswer, state)),
          
          const SizedBox(height: 24),
          
          if (state.selectedAnswer != null)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: state.isChecking ? null : () => _cubit.submitAnswer(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF616161),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  AppLocalizations.of(context)!.next,
                  style: AppThemes.bodyLarge.copyWith(
                    color: Colors.white,
                    fontWeight: AppThemes.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSentenceWithBlank(String sentence, int bulletNumber, VocalQuestionAnswering state) {
    final parts = sentence.split('_____');
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            margin: const EdgeInsets.only(top: 2),
            decoration: const BoxDecoration(
              color: Color(0xFFFFA726),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              '${bulletNumber + 1}',
              style: AppThemes.bodySmall.copyWith(
                color: Colors.white,
                fontWeight: AppThemes.bold,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: 12),
          
          Expanded(
            child: RichText(
              text: TextSpan(
                style: AppThemes.bodyMedium.copyWith(
                  color: AppColors.textPrimary,
                  height: 1.6,
                ),
                children: [
                  TextSpan(text: parts[0]),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: state.selectedAnswer != null 
                            ? (state.isChecking 
                                ? (state.selectedAnswer == state.questions[state.currentIndex].correctAnswer 
                                    ? const Color(0xFF4CAF50).withValues(alpha: 0.2)
                                    : const Color(0xFFE53935).withValues(alpha: 0.2))
                                : const Color(0xFF2196F3).withValues(alpha: 0.2))
                            : AppColors.background,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        state.selectedAnswer ?? '          ',
                        style: AppThemes.bodyMedium.copyWith(
                          color: state.selectedAnswer != null ? AppColors.textPrimary : Colors.transparent,
                          fontWeight: AppThemes.semiBold,
                        ),
                      ),
                    ),
                  ),
                  if (parts.length > 1) TextSpan(text: parts[1]),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionButton(String option, String correctAnswer, VocalQuestionAnswering state) {
    final isSelected = state.selectedAnswer == option;
    final isCorrect = option == correctAnswer;
    
    Color borderColor = AppColors.textSecondary.withValues(alpha: 0.3);
    Color bgColor = Colors.white;
    Color textColor = AppColors.textPrimary;
    
    if (isSelected) {
      if (state.isChecking) {
        if (isCorrect) {
          borderColor = const Color(0xFF4CAF50);
          bgColor = const Color(0xFF4CAF50).withValues(alpha: 0.1);
          textColor = const Color(0xFF4CAF50);
        } else {
          borderColor = const Color(0xFFE53935);
          bgColor = const Color(0xFFE53935).withValues(alpha: 0.1);
          textColor = const Color(0xFFE53935);
        }
      } else {
        borderColor = const Color(0xFF2196F3);
        bgColor = const Color(0xFF2196F3).withValues(alpha: 0.1);
        textColor = const Color(0xFF2196F3);
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: state.isChecking ? null : () => _cubit.selectAnswer(option),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor, width: 2),
          ),
          child: Row(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? textColor : AppColors.textSecondary.withValues(alpha: 0.3),
                    width: 2,
                  ),
                  color: isSelected ? textColor : Colors.transparent,
                ),
                child: isSelected
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  option,
                  style: AppThemes.bodyLarge.copyWith(
                    color: textColor,
                    fontWeight: isSelected ? AppThemes.semiBold : AppThemes.regular,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildCompletionScreen(VocalQuestionCompleted state) {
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
                color: const Color(0xFF9E9E9E).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: Color(0xFF9E9E9E),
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
                color: const Color(0xFF9E9E9E),
                fontWeight: AppThemes.semiBold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${l10n.correct}: ${state.correctCount} | ${l10n.wrong}: ${state.questions.length - state.correctCount}',
              style: AppThemes.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 40),
            
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuestionResultPage(
                        results: state.results,
                        lessonTitle: widget.lessonTitle,
                      ),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF9E9E9E), width: 2),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.list, color: Color(0xFF9E9E9E)),
                label: Text(
                  l10n.viewResult,
                  style: AppThemes.bodyLarge.copyWith(
                    color: const Color(0xFF9E9E9E),
                    fontWeight: AppThemes.bold,
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 12),
            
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
                  backgroundColor: const Color(0xFF9E9E9E),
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
          ],
        ),
      ),
    );
  }
}

// Custom painter for bubble animation
class BubblePainter extends CustomPainter {
  final Animation<double> animation;
  final String word;

  BubblePainter({required this.animation, required this.word}) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    
    final letters = word.split('');
    for (int i = 0; i < math.min(letters.length, 6); i++) {
      final progress = (animation.value + i * 0.2) % 1.0;
      final x = size.width * (0.2 + i * 0.15);
      final y = size.height * progress;
      final radius = 20 + math.sin(progress * math.pi) * 10;
      
      paint.color = const Color(0xFF2196F3).withValues(alpha: 0.1 * (1 - progress));
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
