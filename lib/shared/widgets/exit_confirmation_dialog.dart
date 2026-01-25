import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../commons/app_colors.dart';
import '../commons/app_text_style.dart';

class ExitConfirmationDialog {
  static Future<bool?> show(BuildContext context) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder:
          (dialogContext) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            titlePadding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
            contentPadding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
            actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            title: Row(
              children: [
                const Icon(
                  Icons.warning_amber_rounded,
                  color: AppColors.danger_500,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text('Exit?', style: AppTextStyle.nunito18W700),
                ),
              ],
            ),
            content: Text(
              'Are you sure you want to exit? Your progress will be lost.',
              style: AppTextStyle.nunito16W400.copyWith(
                color: AppColors.neutral_500,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => dialogContext.pop(false),
                child: Text(
                  'Cancel',
                  style: AppTextStyle.nunito16W700.copyWith(
                    color: AppColors.neutral_500,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () => dialogContext.pop(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.danger_500,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  elevation: 2,
                ),
                child: Text('Exit', style: AppTextStyle.nunito16W700),
              ),
            ],
          ),
    );
  }
}
