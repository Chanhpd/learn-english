import 'package:flutter/material.dart';
import '../../../../commons/app_colors.dart';
import '../../../../commons/app_themes.dart';
import '../../../../shared/extensions/build_context_ext.dart';
import '../saved_words_page.dart';

class SavedWordsFilterChips extends StatelessWidget {
  final SavedWordsFilter selectedFilter;
  final Function(SavedWordsFilter) onFilterChanged;

  const SavedWordsFilterChips({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildFilterChip(
            label: context.l10n.allWords,
            icon: Icons.list_rounded,
            filter: SavedWordsFilter.all,
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            label: context.l10n.needReview,
            icon: Icons.schedule,
            filter: SavedWordsFilter.needReview,
            color: Colors.orange,
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            label: context.l10n.recent,
            icon: Icons.access_time,
            filter: SavedWordsFilter.recent,
            color: Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required IconData icon,
    required SavedWordsFilter filter,
    Color? color,
  }) {
    final isSelected = selectedFilter == filter;
    final chipColor = color ?? const Color(0xFF4A90E2);

    return FilterChip(
      selected: isSelected,
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: isSelected ? Colors.white : chipColor,
          ),
          const SizedBox(width: 6),
          Text(label),
        ],
      ),
      onSelected: (_) => onFilterChanged(filter),
      backgroundColor: Colors.white,
      selectedColor: chipColor,
      checkmarkColor: Colors.white,
      labelStyle: AppThemes.bodySmall.copyWith(
        color: isSelected ? Colors.white : AppColors.textPrimary,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      side: BorderSide(
        color: isSelected ? chipColor : AppColors.border,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
    );
  }
}
