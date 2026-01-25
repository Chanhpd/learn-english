import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../commons/app_colors.dart';
import '../../../../commons/app_themes.dart';
import '../../../../models/streak_data.dart';
import '../../../../shared/extensions/build_context_ext.dart';
import '../bloc/home_cubit.dart';
import '../bloc/home_state.dart';

/// A card widget displaying the user's daily streak with weekly check-in progress
class StreakCard extends StatelessWidget {
  const StreakCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          previous.streakData != current.streakData,
      builder: (context, state) {
        return _buildCard(context, state.streakData);
      },
    );
  }

  Widget _buildCard(BuildContext context, StreakData streakData) {
    // Day labels - localized
    final dayLabels = [
      context.l10n.mondayShort,
      context.l10n.tuesdayShort,
      context.l10n.wednesdayShort,
      context.l10n.thursdayShort,
      context.l10n.fridayShort,
      context.l10n.saturdayShort,
      context.l10n.sundayShort,
    ];

    final currentDayIndex = StreakData.currentDayOfWeekIndex;

    return Container(
      padding: const EdgeInsets.all(AppThemes.spacing16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: AppColors.primary,
          width: 2,
        ),
      ),
      child: Column(
        children: [
          // Header row: Fire icon + streak info + gift icon
          Row(
            children: [
              // Fire icon with streak count badge
              _buildFireIcon(streakData.streakCount),
              const SizedBox(width: 12),
              // Streak text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.oneStepADay,
                      style: AppThemes.bodyLarge.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                        fontSize: 15,
                      ),
                    ),

                  ],
                ),
              ),
              // Gift icon
              _buildGiftIcon(),
            ],
          ),
          const SizedBox(height: 16),
          // Week days row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (index) {
              final isCheckedIn = streakData.weeklyCheckIns[index] != null;
              final isToday = index == currentDayIndex;

              return _buildDayCircle(
                label: dayLabels[index],
                isCheckedIn: isCheckedIn,
                isToday: isToday,
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildFireIcon(int streakCount) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFF9D4D), Color(0xFFFF6B35)],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: Text('🔥', style: TextStyle(fontSize: 24)),
          ),
        ),
        // Streak count badge
        if (streakCount > 0)
          Positioned(
            top: -4,
            right: -4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFFF6B35),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              child: Text(
                '$streakCount',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildGiftIcon() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0E6),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Center(child: Text('🎁', style: TextStyle(fontSize: 22))),
    );
  }

  Widget _buildDayCircle({
    required String label,
    required bool isCheckedIn,
    required bool isToday,
  }) {
    return Column(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCheckedIn
                ? const Color(0xFFFF9D4D)
                : const Color(0xFFF0F0F0),
            border: isToday && !isCheckedIn
                ? Border.all(color: const Color(0xFFFF9D4D), width: 2)
                : null,
          ),
          child: isCheckedIn
              ? const Center(
                  child: Icon(Icons.check, color: Colors.white, size: 20),
                )
              : null,
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
            color: isToday ? const Color(0xFFFF9D4D) : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

}
