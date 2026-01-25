import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../blocs/saved_vocabulary/saved_vocabulary_cubit.dart';
import '../../../../blocs/saved_vocabulary/saved_vocabulary_state.dart';
import '../../../../commons/app_colors.dart';
import '../../../../commons/app_themes.dart';
import '../../../../shared/extensions/build_context_ext.dart';

class SavedWordsStatistics extends StatefulWidget {
  const SavedWordsStatistics({super.key});

  @override
  State<SavedWordsStatistics> createState() => _SavedWordsStatisticsState();
}

class _SavedWordsStatisticsState extends State<SavedWordsStatistics> {
  @override
  void initState() {
    super.initState();
    context.read<SavedVocabularyCubit>().loadStatistics();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.textSecondary.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.analytics_outlined,
                      color: AppColors.textPrimary,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      context.l10n.savedWordsStatistics,
                      style: AppThemes.heading3.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                BlocBuilder<SavedVocabularyCubit, SavedVocabularyState>(
                  builder: (context, state) {
                    if (state is SavedVocabularyLoading) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }

                    if (state is SavedStatisticsLoaded) {
                      return Column(
                        children: [
                          _buildStatRow(
                            icon: Icons.bookmark,
                            label: context.l10n.totalSaved,
                            value: state.statistics.totalSaved.toString(),
                            color: const Color(0xFF4A90E2),
                          ),
                          const SizedBox(height: 16),
                          _buildStatRow(
                            icon: Icons.schedule,
                            label: context.l10n.needReview,
                            value: state.statistics.needReview.toString(),
                            color: Colors.orange,
                          ),
                          const SizedBox(height: 16),
                          _buildStatRow(
                            icon: Icons.check_circle,
                            label: context.l10n.reviewedToday,
                            value: state.statistics.reviewedToday.toString(),
                            color: Colors.green,
                          ),
                          const SizedBox(height: 16),
                          _buildStatRow(
                            icon: Icons.calendar_today,
                            label: 'Saved This Week',
                            value: state.statistics.savedThisWeek.toString(),
                            color: Colors.purple,
                          ),
                          if (state.statistics.byTopic.isNotEmpty) ...[
                            const SizedBox(height: 24),
                            const Divider(),
                            const SizedBox(height: 16),
                            Text(
                              'By Topic',
                              style: AppThemes.bodyMedium.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ...state.statistics.byTopic.entries.map(
                              (entry) => Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        entry.key,
                                        style: AppThemes.bodySmall.copyWith(
                                          color: AppColors.textSecondary,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF4A90E2)
                                            .withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        entry.value.toString(),
                                        style: AppThemes.bodySmall.copyWith(
                                          color: const Color(0xFF4A90E2),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: AppThemes.bodyMedium.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
          Text(
            value,
            style: AppThemes.heading3.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
