import 'package:flutter/material.dart';

import '../../../../commons/app_colors.dart';
import '../../../../commons/app_images.dart';
import '../../../../commons/app_themes.dart';
import '../../../../shared/extensions/build_context_ext.dart';

class WelcomeHomeCard extends StatelessWidget {
  const WelcomeHomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: AppColors.primary, width: 2),
      ),
      child: Container(
        padding: const EdgeInsets.all(AppThemes.spacing20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: const DecorationImage(
            image: AssetImage(AppImages.decor1),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              context.l10n.dailyLesson,
              style: AppThemes.heading3.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: AppThemes.spacing8),
            // Content
            Row(
              children: [
                // Text content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.unlockLesson('Beijing Adventures'),
                        style: AppThemes.bodyMedium.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        '- ${context.l10n.unit1Greeting}',
                        style: AppThemes.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: AppThemes.spacing12),
                      // Start button
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF7CB342),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          context.l10n.startLesson,
                          style: AppThemes.bodyMedium.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppThemes.spacing16),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
