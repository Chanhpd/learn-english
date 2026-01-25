import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../commons/app_colors.dart';
import '../../../../commons/app_images.dart';
import '../../../../commons/app_themes.dart';
import '../../../../shared/extensions/build_context_ext.dart';
import '../bloc/home_cubit.dart';
import '../bloc/home_state.dart';

class HeaderHomeCard extends StatelessWidget {
  const HeaderHomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top bar with logo, greeting and actions
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo and greeting
            Row(
              children: [
                // Logo
                Image.asset(
                  AppImages.owl,
                  fit: BoxFit.contain,
                  width: 48,
                  height: 48,
                ),
                const SizedBox(width: 4),
                // App name
                Text(
                  context.l10n.appName,
                  style: AppThemes.heading3.copyWith(
                    color: AppColors.textOnPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppThemes.spacing2),
        // User greeting row
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Image.asset(
                AppImages.panda,
                fit: BoxFit.contain,
                height: 60,
              ),
            ),
            // Greeting text
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                return Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Text(
                      context.l10n.greetingUser(state.userName),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: AppThemes.heading3.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}
