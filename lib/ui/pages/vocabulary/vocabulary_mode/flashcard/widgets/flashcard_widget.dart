import 'dart:math';
import 'package:learn_english/commons/app_images.dart';
import 'package:learn_english/shared/utils/tts_services.dart';
import 'package:flutter/material.dart';
import '../../../../../../commons/app_colors.dart';
import '../../../../../../commons/app_themes.dart';
import '../../../../../../generated/l10n/app_localizations.dart';
import '../../../../../../models/entities/vocabulary.dart';
import '../bloc/vocal_flashcard_cubit.dart';

class FlashcardWidget extends StatefulWidget {
  final Vocabulary flashcard;
  final FlashcardMode mode;
  final VoidCallback onCorrect;
  final VoidCallback onWrong;

  const FlashcardWidget({
    super.key,
    required this.flashcard,
    required this.mode,
    required this.onCorrect,
    required this.onWrong,
  });

  @override
  State<FlashcardWidget> createState() => _FlashcardWidgetState();
}

class _FlashcardWidgetState extends State<FlashcardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isFlipped = false;
  bool _showButtons = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flipCard() {
    if (_isFlipped) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    setState(() {
      _isFlipped = !_isFlipped;
      _showButtons = _isFlipped;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Top buttons
          _buildTopButtons(),

          const SizedBox(height: 30),

          // Flashcard
          Expanded(
            child: GestureDetector(
              onTap: _flipCard,
              child: AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  final angle = _animation.value * pi;
                  final isFrontVisible = angle <= pi / 2;

                  return Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateY(angle),
                    child: isFrontVisible
                        ? _buildFrontCard()
                        : Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.identity()..rotateY(pi),
                            child: _buildBackCard(),
                          ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Bottom button and answer buttons
          if (!_showButtons)
            _buildDefinitionButton()
          else
            _buildAnswerButtons(),
        ],
      ),
    );
  }

  Widget _buildTopButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: Image.asset(AppImages.boxAdd, width: 20, height: 20),
            onPressed: () {
              // TODO: Add to custom list
            },
          ),
        ),
        // const SizedBox(width: 12),
        // Container(
        //   width: 40,
        //   height: 40,
        //   decoration: BoxDecoration(
        //     color: Colors.white,
        //     shape: BoxShape.circle,
        //     boxShadow: [
        //       BoxShadow(
        //         color: Colors.black.withValues(alpha: 0.1),
        //         blurRadius: 8,
        //         offset: const Offset(0, 2),
        //       ),
        //     ],
        //   ),
        //   child: IconButton(
        //     padding: EdgeInsets.zero,
        //     icon: Image.asset(AppImages.folderAdd, width: 20, height: 20),
        //     onPressed: () {
        //       // TODO: Add to word list
        //     },
        //   ),
        // ),
        const SizedBox(width: 12),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: Image.asset(AppImages.volume, width: 20, height: 20),
            onPressed: () {
              TtsServices().speak(widget.flashcard.word);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFrontCard() {
    final showWord = widget.mode == FlashcardMode.wordFirst;
    final mainText = showWord
        ? widget.flashcard.word
        : widget.flashcard.meaning;
    final subText = showWord ? (widget.flashcard.phonetic ?? '') : '';

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF26A69A), Color(0xFF4DB6AC)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF26A69A).withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (showWord) ...[
            Text(
              mainText,
              style: AppThemes.heading1.copyWith(
                fontSize: 40,
                fontWeight: AppThemes.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            if (subText.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                subText,
                style: AppThemes.bodyLarge.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
            if (widget.flashcard.partOfSpeech != null) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  widget.flashcard.partOfSpeech!,
                  style: AppThemes.bodyMedium.copyWith(
                    color: Colors.white,
                    fontWeight: AppThemes.semiBold,
                  ),
                ),
              ),
            ],
          ] else ...[
            Text(
              mainText,
              style: AppThemes.heading1.copyWith(
                fontSize: 36,
                fontWeight: AppThemes.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBackCard() {
    final showMeaning = widget.mode == FlashcardMode.wordFirst;
    final mainText = showMeaning
        ? widget.flashcard.meaning
        : widget.flashcard.word;
    final subText = showMeaning ? '' : (widget.flashcard.phonetic ?? '');

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            mainText,
            style: AppThemes.heading1.copyWith(
              fontSize: 36,
              fontWeight: AppThemes.bold,
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          if (subText.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              subText,
              style: AppThemes.bodyLarge.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDefinitionButton() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF26A69A), Color(0xFF4DB6AC)],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF26A69A).withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.play_arrow, color: Colors.white, size: 20),
          const SizedBox(width: 8),
          Text(
            l10n.tapToViewDefinition,
            style: AppThemes.bodyLarge.copyWith(
              color: Colors.white,
              fontWeight: AppThemes.semiBold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnswerButtons() {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      children: [
        // Back button
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: const Color(0xFF00BCD4),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00BCD4).withValues(alpha: 0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: _flipCard,
          ),
        ),

        const SizedBox(width: 16),

        // Wrong button
        Expanded(
          child: InkWell(
            onTap: widget.onWrong,
            borderRadius: BorderRadius.circular(30),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: const Color(0xFFE53935), width: 2),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE53935),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    l10n.wrong,
                    style: AppThemes.bodyLarge.copyWith(
                      color: const Color(0xFFE53935),
                      fontWeight: AppThemes.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(width: 16),

        // Correct button
        Expanded(
          child: InkWell(
            onTap: widget.onCorrect,
            borderRadius: BorderRadius.circular(30),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: const Color(0xFF4CAF50), width: 2),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                      color: Color(0xFF4CAF50),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    l10n.correct,
                    style: AppThemes.bodyLarge.copyWith(
                      color: const Color(0xFF4CAF50),
                      fontWeight: AppThemes.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
