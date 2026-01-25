import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../commons/app_colors.dart';
import '../../../commons/app_themes.dart';
import '../../../shared/extensions/build_context_ext.dart';
import '../../widgets/buttons/app_button.dart';
import 'learning_cubit.dart';
import 'learning_state.dart';

class LearningPage extends StatelessWidget {
  const LearningPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          context.l10n.learningPage,
          style: AppThemes.heading3,
        ),
        backgroundColor: AppColors.surface,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<LearningCubit>().refreshData();
            },
          ),
        ],
      ),
      body: BlocConsumer<LearningCubit, LearningState>(
        listener: (context, state) {
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: AppColors.error,
                action: SnackBarAction(
                  label: 'Retry',
                  textColor: AppColors.textOnPrimary,
                  onPressed: () {
                    context.read<LearningCubit>().refreshData();
                  },
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<LearningCubit>().refreshData();
            },
            color: AppColors.primary,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(AppThemes.spacing16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProgressOverview(context, state),
                  const SizedBox(height: AppThemes.spacing24),
                  _buildSkillModulesSection(context, state),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressOverview(BuildContext context, LearningState state) {
    return Container(
      padding: const EdgeInsets.all(AppThemes.spacing20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(AppThemes.radiusLarge),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.l10n.overallProgress,
                style: AppThemes.heading3.copyWith(
                  color: AppColors.textOnPrimary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppThemes.spacing12,
                  vertical: AppThemes.spacing4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.textOnPrimary.withValues(alpha: 0.2 ),
                  borderRadius: BorderRadius.circular(AppThemes.radiusSmall),
                ),
                child: Text(
                  '${(context.read<LearningCubit>().getOverallProgress() * 100).toInt()}%',
                  style: AppThemes.bodyMedium.copyWith(
                    color: AppColors.textOnPrimary,
                    fontWeight: AppThemes.semiBold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppThemes.spacing16),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppThemes.radiusSmall),
            child: LinearProgressIndicator(
              value: context.read<LearningCubit>().getOverallProgress(),
              backgroundColor: AppColors.textOnPrimary.withValues(alpha: 0.3 ),
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.textOnPrimary,
              ),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: AppThemes.spacing16),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  context,
                  icon: '📚',
                  label: context.l10n.totalLessons,
                  value: '${state.userProgress.totalLessonsCompleted}',
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  context,
                  icon: '⏱️',
                  label: context.l10n.timeSpent,
                  value: '${(state.userProgress.totalTimeSpent / 60).toInt()}h',
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  context,
                  icon: '🔥',
                  label: context.l10n.currentStreak,
                  value: '${state.userProgress.currentStreak}',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context, {
    required String icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Text(
          icon,
          style: const TextStyle(fontSize: 24),
        ),
        const SizedBox(height: AppThemes.spacing4),
        Text(
          value,
          style: AppThemes.heading3.copyWith(
            color: AppColors.textOnPrimary,
            fontSize: 20,
          ),
        ),
        Text(
          label,
          style: AppThemes.bodySmall.copyWith(
            color: AppColors.textOnPrimary.withValues(alpha: 0.8 ),
            fontSize: 10,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildSkillModulesSection(BuildContext context, LearningState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.skillModules,
          style: AppThemes.heading2,
        ),
        const SizedBox(height: AppThemes.spacing8),
        Text(
          context.l10n.selectSkill,
          style: AppThemes.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: AppThemes.spacing16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: AppThemes.spacing12,
            mainAxisSpacing: AppThemes.spacing12,
            childAspectRatio: 0.85,
          ),
          itemCount: state.skillModules.length,
          itemBuilder: (context, index) {
            final module = state.skillModules[index];
            return _buildSkillModuleCard(context, module, state);
          },
        ),
      ],
    );
  }

  Widget _buildSkillModuleCard(
    BuildContext context,
    SkillModule module,
    LearningState state,
  ) {
    final isLocked = module.isLocked;
    final isCompleted = module.isCompleted;

    return GestureDetector(
      onTap: () {
        if (!isLocked) {
          context.read<LearningCubit>().selectSkillModule(module);
          // TODO: Navigate to specific skill module page
          _showSkillModuleDetails(context, module);
        } else {
          context.read<LearningCubit>().selectSkillModule(module);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: isLocked 
              ? AppColors.surfaceVariant 
              : AppColors.surface,
          borderRadius: BorderRadius.circular(AppThemes.radiusLarge),
          border: Border.all(
            color: isCompleted 
                ? AppColors.success 
                : isLocked 
                    ? AppColors.border.withValues(alpha: 0.5 )
                    : AppColors.border,
            width: isCompleted ? 2 : 1,
          ),
          boxShadow: isLocked ? null : [
            const BoxShadow(
              color: AppColors.shadowLight,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppThemes.spacing16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        module.iconEmoji,
                        style: TextStyle(
                          fontSize: 32,
                          color: isLocked ? Colors.grey : null,
                        ),
                      ),
                      if (isCompleted)
                        const Icon(
                          Icons.check_circle,
                          color: AppColors.success,
                          size: 24,
                        ),
                      if (isLocked)
                        const Icon(
                          Icons.lock,
                          color: AppColors.textDisabled,
                          size: 20,
                        ),
                    ],
                  ),
                  const SizedBox(height: AppThemes.spacing12),
                  Text(
                    _getLocalizedSkillName(context, module.skillType),
                    style: AppThemes.heading3.copyWith(
                      fontSize: 18,
                      color: isLocked 
                          ? AppColors.textDisabled 
                          : AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppThemes.spacing4),
                  Text(
                    _getLocalizedSkillDescription(context, module.skillType),
                    style: AppThemes.bodySmall.copyWith(
                      color: isLocked 
                          ? AppColors.textDisabled 
                          : AppColors.textSecondary,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  if (!isLocked) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${module.completedLessons}/${module.totalLessons}',
                          style: AppThemes.bodySmall.copyWith(
                            fontWeight: AppThemes.semiBold,
                            color: AppColors.primary,
                          ),
                        ),
                        Text(
                          '${(module.progress * 100).toInt()}%',
                          style: AppThemes.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppThemes.spacing8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppThemes.radiusSmall),
                      child: LinearProgressIndicator(
                        value: module.progress,
                        backgroundColor: AppColors.border,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          isCompleted ? AppColors.success : AppColors.primary,
                        ),
                        minHeight: 4,
                      ),
                    ),
                  ] else ...[
                    const Spacer(),
                    Text(
                      context.l10n.locked,
                      style: AppThemes.bodySmall.copyWith(
                        color: AppColors.textDisabled,
                        fontWeight: AppThemes.medium,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (isLocked)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface.withValues(alpha: 0.7 ),
                    borderRadius: BorderRadius.circular(AppThemes.radiusLarge),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _getLocalizedSkillName(BuildContext context, SkillType skillType) {
    switch (skillType) {
      case SkillType.listening:
        return context.l10n.listening;
      case SkillType.speaking:
        return context.l10n.speaking;
      case SkillType.reading:
        return context.l10n.reading;
      case SkillType.writing:
        return context.l10n.writing;
    }
  }

  String _getLocalizedSkillDescription(BuildContext context, SkillType skillType) {
    switch (skillType) {
      case SkillType.listening:
        return context.l10n.listeningDesc;
      case SkillType.speaking:
        return context.l10n.speakingDesc;
      case SkillType.reading:
        return context.l10n.readingDesc;
      case SkillType.writing:
        return context.l10n.writingDesc;
    }
  }

  void _showSkillModuleDetails(BuildContext context, SkillModule module) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildSkillModuleBottomSheet(context, module),
    );
  }

  Widget _buildSkillModuleBottomSheet(BuildContext context, SkillModule module) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppThemes.radiusXLarge),
          topRight: Radius.circular(AppThemes.radiusXLarge),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: AppThemes.spacing12),
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(AppThemes.spacing24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        module.iconEmoji,
                        style: const TextStyle(fontSize: 48),
                      ),
                      const SizedBox(width: AppThemes.spacing16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _getLocalizedSkillName(context, module.skillType),
                              style: AppThemes.heading1.copyWith(fontSize: 28),
                            ),
                            const SizedBox(height: AppThemes.spacing4),
                            Text(
                              _getLocalizedSkillDescription(context, module.skillType),
                              style: AppThemes.bodyMedium.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppThemes.spacing24),
                  _buildProgressStats(context, module),
                  const SizedBox(height: AppThemes.spacing24),
                  Text(
                    context.l10n.keyFeatures,
                    style: AppThemes.heading3,
                  ),
                  const SizedBox(height: AppThemes.spacing12),
                  ...module.keyFeatures.map((feature) => Padding(
                    padding: const EdgeInsets.only(bottom: AppThemes.spacing8),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle,
                          color: AppColors.success,
                          size: 20,
                        ),
                        const SizedBox(width: AppThemes.spacing8),
                        Expanded(
                          child: Text(
                            feature,
                            style: AppThemes.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  )),
                  const Spacer(),
                  AppButton(
                    text: module.completedLessons > 0 
                        ? context.l10n.continueee
                        : context.l10n.startLearning,
                    fullWidth: true,
                    onPressed: () {
                      Navigator.pop(context);
                      // TODO: Navigate to specific skill lessons
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressStats(BuildContext context, SkillModule module) {
    return Container(
      padding: const EdgeInsets.all(AppThemes.spacing16),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppThemes.radiusMedium),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Text(
                  '${module.completedLessons}',
                  style: AppThemes.heading2.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                Text(
                  context.l10n.completedLessons,
                  style: AppThemes.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 1,
            height: 40,
            color: AppColors.border,
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  '${module.totalLessons}',
                  style: AppThemes.heading2.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  context.l10n.totalLessons,
                  style: AppThemes.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 1,
            height: 40,
            color: AppColors.border,
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  '${(module.progress * 100).toInt()}%',
                  style: AppThemes.heading2.copyWith(
                    color: module.isCompleted 
                        ? AppColors.success 
                        : AppColors.accent,
                  ),
                ),
                Text(
                  context.l10n.completed,
                  style: AppThemes.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

