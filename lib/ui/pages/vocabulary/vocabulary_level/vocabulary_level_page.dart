import 'package:learn_english/shared/extensions/build_context_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../commons/app_colors.dart';
import '../../../../commons/app_themes.dart';
import 'bloc/vocabulary_level_cubit.dart';
import 'widget/level_card.dart';

class VocabularyLevelPage extends StatelessWidget {
  const VocabularyLevelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VocabularyLevelCubit()..loadLevels(),
      child: const _VocabularyLevelPageContent(),
    );
  }
}

class _VocabularyLevelPageContent extends StatefulWidget {
  const _VocabularyLevelPageContent();

  @override
  State<_VocabularyLevelPageContent> createState() =>
      _VocabularyLevelPageContentState();
}

class _VocabularyLevelPageContentState
    extends State<_VocabularyLevelPageContent> {
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Map localization key to localized description
  String _getLocalizedDescription(String descriptionKey) {
    switch (descriptionKey) {
      case 'hsk1Description':
        return context.l10n.hsk1Description;
      case 'hsk2Description':
        return context.l10n.hsk2Description;
      case 'hsk3Description':
        return context.l10n.hsk3Description;
      case 'hsk4Description':
        return context.l10n.hsk4Description;
      case 'hsk5Description':
        return context.l10n.hsk5Description;
      case 'hsk6Description':
        return context.l10n.hsk6Description;
      default:
        return descriptionKey; // Fallback to key if not found
    }
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.surface,
              AppColors.surface.withValues(alpha: 0.95),
            ],
          ),
        ),
      ),
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.primary,
            size: 20,
          ),
          onPressed: () =>context.pop(),
        ),
      ),
      title: Text(
        context.l10n.vocabularyLevelPageTitle,
        style: AppThemes.heading3.copyWith(
          color: AppColors.textPrimary,
          fontWeight: AppThemes.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: BlocBuilder<VocabularyLevelCubit, VocabularyLevelState>(
        builder: (context, state) {
          if (state is VocabularyLevelLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is VocabularyLevelError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(state.message),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<VocabularyLevelCubit>().loadLevels();
                    },
                    child:  Text(context.l10n.retry),
                  ),
                ],
              ),
            );
          } else if (state is VocabularyLevelLoaded) {
            final filteredLevels =
            context.read<VocabularyLevelCubit>().getFilteredLevels();

            if (filteredLevels.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.search_off,
                        size: 48, color: AppColors.textSecondary),
                    const SizedBox(height: 16),
                    Text(context.l10n.noLevelsFound),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        _searchController.clear();
                        context.read<VocabularyLevelCubit>().searchLevels('');
                      },
                      child: Text(context.l10n.clearSearch),
                    ),
                  ],
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(AppThemes.spacing16),
              itemCount: filteredLevels.length,
              separatorBuilder: (context, index) =>
              const SizedBox(height: AppThemes.spacing16),
              itemBuilder: (context, index) {
                final level = filteredLevels[index];
                return LevelCard(
                  id: level.id,
                  level: level.code,
                  title: level.title,
                  description: _getLocalizedDescription(level.description),
                  color: level.color,
                  lightColor: level.lightColor,
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}