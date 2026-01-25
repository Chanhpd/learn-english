import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../commons/app_colors.dart';
import '../../../../../commons/app_themes.dart';
import '../../../../../generated/l10n/app_localizations.dart';
import '../../../../../models/entities/vocabulary.dart';
import '../../../../../shared/utils/tts_services.dart';
import '../mode_selection_page.dart';
import 'widgets/spelling_result_review_page.dart';
import 'bloc/vocal_spelling_cubit.dart';

class VocalSpellingPage extends StatelessWidget {
  final String lessonTitle;
  final int lessonId;
  final List<Vocabulary>? vocabularies;

  const VocalSpellingPage({
    super.key,
    required this.lessonTitle,
    required this.lessonId,
    this.vocabularies,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          VocalSpellingCubit(vocabularies: vocabularies)
            ..loadSpellingItems(lessonTitle, lessonId),
      child: _VocalSpellingView(
        lessonTitle: lessonTitle,
        lessonId: lessonId,
        vocabularies: vocabularies,
      ),
    );
  }
}

class _VocalSpellingView extends StatefulWidget {
  final String lessonTitle;
  final int lessonId;
  final List<Vocabulary>? vocabularies;

  const _VocalSpellingView({
    required this.lessonTitle,
    required this.lessonId,
    this.vocabularies,
  });

  @override
  State<_VocalSpellingView> createState() => _VocalSpellingViewState();
}

class _VocalSpellingViewState extends State<_VocalSpellingView> {
  late VocalSpellingCubit _cubit;
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<VocalSpellingCubit>();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<String> _getHintLetters(String word) {
    final letters = word.split('').toSet().toList();

    // Detect if word contains Chinese characters
    final containsChinese = word.runes.any(
      (rune) => rune >= 0x4E00 && rune <= 0x9FFF,
    );

    // Add some random letters to make it harder
    List<String> randomLetters;
    if (containsChinese) {
      // Common Chinese characters for random selection
      final allLetters =
          '的一是不了人我在有他这为之大来以个中上们到说国和地也子时道出而要于就下得可你年生自会那后能对着事其里所去行过家十用发天如然作方成者多日都三小军二无同么经法当起与好看学进种将还分此心前面又定见只主没公从'
              .split('');
      randomLetters = allLetters
          .where((l) => !letters.contains(l))
          .take(3)
          .toList();
    } else {
      final allLetters = 'abcdefghijklmnopqrstuvwxyz'.split('');
      randomLetters = allLetters
          .where((l) => !letters.contains(l))
          .take(3)
          .toList();
    }

    letters.addAll(randomLetters);
    letters.shuffle();

    return letters;
  }

  void _checkAnswer(VocalSpellingAnswering state) {
    final currentItem = state.items[state.currentIndex];
    final userAnswer = state.userInput.trim().toLowerCase();
    final isCorrect = userAnswer == currentItem.word.toLowerCase();

    _cubit.submitAnswer();

    // Show result dialog immediately
    Future.delayed(const Duration(milliseconds: 100), () {
      _showResultDialog(isCorrect, currentItem.word);
    });
  }

  void _showResultDialog(bool isCorrect, String correctAnswer) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: isCorrect
              ? const Color(0xFF4CAF50)
              : const Color(0xFFE53935),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isCorrect ? Icons.check_circle : Icons.cancel,
                color: Colors.white,
                size: 80,
              ),
              const SizedBox(height: 16),
              Text(
                isCorrect ? l10n.correct : l10n.wrong,
                style: AppThemes.heading2.copyWith(
                  color: Colors.white,
                  fontWeight: AppThemes.bold,
                ),
              ),
              if (!isCorrect) ...[
                const SizedBox(height: 12),
                Text(
                  '${l10n.correctAnswer}: $correctAnswer',
                  style: AppThemes.bodyLarge.copyWith(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
          actions: [
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _controller.clear();
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  l10n.continueButton,
                  style: AppThemes.bodyLarge.copyWith(
                    color: isCorrect
                        ? const Color(0xFF4CAF50)
                        : const Color(0xFFE53935),
                    fontWeight: AppThemes.bold,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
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
    return BlocListener<VocalSpellingCubit, VocalSpellingState>(
      listener: (context, state) {
        // Additional state change handling can be added here if needed
      },
      child: BlocBuilder<VocalSpellingCubit, VocalSpellingState>(
        builder: (context, state) {
          if (state is VocalSpellingInitial || state is VocalSpellingLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (state is VocalSpellingAnswering) {
            // Sync controller with cubit state
            if (_controller.text != state.userInput) {
              _controller.text = state.userInput;
            }

            return Scaffold(
              backgroundColor: AppColors.background,
              appBar: _buildAppBar(state),
              body: Column(
                children: [
                  _buildProgressBar(state),
                  Expanded(child: _buildSpellingContent(state)),
                ],
              ),
            );
          }

          if (state is VocalSpellingCompleted) {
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
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(VocalSpellingAnswering state) {
    return AppBar(
      backgroundColor: const Color(0xFF00BCD4),
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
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
          color: Colors.white,
          fontWeight: AppThemes.semiBold,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.volume_up, color: Colors.white),
          onPressed: () {
            final currentItem = state.items[state.currentIndex];
            TtsServices().speak(currentItem.word);
          },
        ),
      ],
    );
  }

  Widget _buildProgressBar(VocalSpellingAnswering state) {
    return Container(
      color: const Color(0xFF00BCD4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${state.currentIndex + 1}',
                style: AppThemes.bodyMedium.copyWith(
                  color: Colors.white,
                  fontWeight: AppThemes.semiBold,
                ),
              ),
              Text(
                '${state.items.length}',
                style: AppThemes.bodyMedium.copyWith(
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (state.currentIndex + 1) / state.items.length,
              backgroundColor: Colors.white.withValues(alpha: 0.3),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpellingContent(VocalSpellingAnswering state) {
    final l10n = AppLocalizations.of(context)!;
    final currentItem = state.items[state.currentIndex];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 40),

            // Card with meaning
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF4DB6AC), Color(0xFF26A69A)],
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF26A69A).withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    l10n.spellingTitle,
                    style: AppThemes.bodySmall.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    currentItem.meaning,
                    style: AppThemes.heading1.copyWith(
                      color: Colors.white,
                      fontWeight: AppThemes.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),

                  // Action buttons (menu, audio)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      _buildActionButton(
                        icon: Icons.volume_up,
                        onTap: () {
                          TtsServices().speak(currentItem.word);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Input field
            _buildInputField(state),

            const SizedBox(height: 24),

            // Hint letters keyboard
            if (state.showHint) _buildHintKeyboard(currentItem.word),

            const SizedBox(height: 24),

            // Action buttons
            _buildActionButtons(state),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.white, size: 24),
      ),
    );
  }

  Widget _buildInputField(VocalSpellingAnswering state) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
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
      child: TextField(
        controller: _controller,
        textAlign: TextAlign.center,
        style: AppThemes.heading3.copyWith(
          color: AppColors.textPrimary,
          fontWeight: AppThemes.semiBold,
        ),
        decoration: InputDecoration(
          hintText: state.showHint ? '' : l10n.enterWord,
          hintStyle: AppThemes.bodyLarge.copyWith(
            color: AppColors.textSecondary.withValues(alpha: 0.5),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
        onChanged: (value) {
          _cubit.updateInput(value);
        },
      ),
    );
  }

  Widget _buildHintKeyboard(String word) {
    final letters = _getHintLetters(word);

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
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        alignment: WrapAlignment.center,
        children: letters.map((letter) {
          return InkWell(
            onTap: () {
              _cubit.addLetterToInput(letter);
            },
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.textSecondary.withValues(alpha: 0.2),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                letter,
                style: AppThemes.bodyLarge.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: AppThemes.semiBold,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildActionButtons(VocalSpellingAnswering state) {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      children: [
        // Hint button
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              _cubit.toggleHint();
            },
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: BorderSide(
                color: state.showHint
                    ? const Color(0xFFFFA726)
                    : AppColors.textSecondary.withValues(alpha: 0.3),
                width: 2,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              backgroundColor: state.showHint
                  ? const Color(0xFFFFA726).withValues(alpha: 0.1)
                  : Colors.white,
            ),
            icon: Icon(
              Icons.lightbulb_outline,
              color: state.showHint
                  ? const Color(0xFFFFA726)
                  : AppColors.textSecondary,
            ),
            label: Text(
              state.showHint ? l10n.hideHint : l10n.hint,
              style: AppThemes.bodyLarge.copyWith(
                color: state.showHint
                    ? const Color(0xFFFFA726)
                    : AppColors.textSecondary,
                fontWeight: AppThemes.semiBold,
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        // Check button
        Expanded(
          child: ElevatedButton.icon(
            onPressed: state.userInput.isEmpty || state.isChecking
                ? null
                : () => _checkAnswer(state),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4CAF50),
              disabledBackgroundColor: AppColors.textSecondary.withValues(
                alpha: 0.3,
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: Icon(
              state.isChecking ? Icons.hourglass_empty : Icons.check,
              color: Colors.white,
            ),
            label: Text(
              state.isChecking ? l10n.checking : l10n.check,
              style: AppThemes.bodyLarge.copyWith(
                color: Colors.white,
                fontWeight: AppThemes.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCompletionScreen(VocalSpellingCompleted state) {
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
                color: const Color(0xFF9C27B0).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: Color(0xFF9C27B0),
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
                color: const Color(0xFF9C27B0),
                fontWeight: AppThemes.semiBold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${l10n.correct}: ${state.correctCount} | ${l10n.wrong}: ${state.items.length - state.correctCount}',
              style: AppThemes.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 40),

            // Review button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SpellingResultReviewPage(
                        items: state.items,
                        results: state.results,
                        lessonTitle: widget.lessonTitle,
                      ),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF9C27B0), width: 2),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.replay, color: Color(0xFF9C27B0)),
                label: Text(
                  l10n.reviewResult,
                  style: AppThemes.bodyLarge.copyWith(
                    color: const Color(0xFF9C27B0),
                    fontWeight: AppThemes.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Continue button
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
                  backgroundColor: const Color(0xFF9C27B0),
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
