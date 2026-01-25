import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../commons/app_colors.dart';

class BackAppButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const BackAppButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.primary, size: 20),
        onPressed: () {
          if (onPressed != null) {
            onPressed!();
          } else {
            context.pop();
          }
        },
      ),
    );
  }
}
