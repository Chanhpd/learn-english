import 'package:flutter/material.dart';
import '../../../commons/app_colors.dart';
import '../../../commons/app_themes.dart';
import '../../../shared/extensions/build_context_ext.dart';

class PracticePage extends StatelessWidget {
  const PracticePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          context.l10n.practicePage,
          style: AppThemes.heading3,
        ),
        backgroundColor: AppColors.surface,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '🎤',
              style: TextStyle(fontSize: 80),
            ),
            const SizedBox(height: AppThemes.spacing16),
            Text(
              context.l10n.practicePage,
              style: AppThemes.heading2,
            ),
            const SizedBox(height: AppThemes.spacing8),
            Text(
              context.l10n.inDevelopment,
              style: AppThemes.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
