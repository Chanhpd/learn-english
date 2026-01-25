import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../blocs/saved_vocabulary/saved_vocabulary_cubit.dart';
import '../../../blocs/saved_vocabulary/saved_vocabulary_state.dart';
import '../../../commons/app_colors.dart';
import '../../../commons/app_themes.dart';
import '../../../di/service_locator.dart';
import '../../../shared/extensions/build_context_ext.dart';
import '../../widgets/background/decoration_background.dart';
import '../../widgets/buttons/back_button.dart';
import 'widgets/saved_word_card.dart';
import 'widgets/saved_words_filter_chips.dart';
import 'widgets/saved_words_statistics.dart';

enum SavedWordsFilter { all, needReview, recent }

class SavedWordsPage extends StatelessWidget {
  const SavedWordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SavedVocabularyCubit>()..loadSavedVocabularies(),
      child: const _SavedWordsView(),
    );
  }
}

class _SavedWordsView extends StatefulWidget {
  const _SavedWordsView();

  @override
  State<_SavedWordsView> createState() => _SavedWordsViewState();
}

class _SavedWordsViewState extends State<_SavedWordsView> {
  SavedWordsFilter _selectedFilter = SavedWordsFilter.all;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onFilterChanged(SavedWordsFilter filter) {
    setState(() {
      _selectedFilter = filter;
    });

    final cubit = context.read<SavedVocabularyCubit>();

    switch (filter) {
      case SavedWordsFilter.all:
        cubit.loadSavedVocabularies();
        break;
      case SavedWordsFilter.needReview:
        cubit.loadWordsNeedingReview();
        break;
      case SavedWordsFilter.recent:
        cubit.loadRecentlySaved(days: 7);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: DecorationBackground(),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(context),
                Expanded(
                  child: BlocConsumer<SavedVocabularyCubit, SavedVocabularyState>(
                    listener: (context, state) {
                      if (state is SavedVocabularyError) {
                        // Check if it's an authentication error
                        if (state.message.contains('Unauthenticated') || 
                            state.message.contains('Please login')) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(context.l10n.pleaseLoginToAccessSavedWords),
                              backgroundColor: Colors.orange,
                              action: SnackBarAction(
                                label: context.l10n.login,
                                textColor: Colors.white,
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  // Navigate to login - adjust route as needed
                                  // context.push('/login');
                                },
                              ),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(state.message),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      } else if (state is VocabularyRemoved) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.message),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      if (state is SavedVocabularyLoading) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      if (state is SavedVocabulariesLoaded) {
                        return _buildLoadedContent(context, state);
                      }

                      if (state is SavedVocabularyError) {
                        return _buildErrorState(
                          context,
                          state.message,
                          isAuthError: state.message.contains('Unauthenticated') || 
                                      state.message.contains('Please login'),
                        );
                      }

                      return _buildEmptyState(context);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          Row(
            children: [
              BackAppButton(
                onPressed: () => Navigator.of(context).pop(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  context.l10n.myList,
                  style: AppThemes.heading3.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // Statistics button
              IconButton(
                onPressed: () {
                  _showStatistics(context);
                },
                icon: const Icon(Icons.analytics_outlined),
                tooltip: context.l10n.statistics,
              ),
            
            ],
          ),
          const SizedBox(height: 12),
          _buildSearchBar(),
          const SizedBox(height: 12),
          SavedWordsFilterChips(
            selectedFilter: _selectedFilter,
            onFilterChanged: _onFilterChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            _searchQuery = value.toLowerCase();
          });
        },
        decoration: InputDecoration(
          hintText: context.l10n.searchSavedWords,
          hintStyle: AppThemes.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
          prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, size: 20),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {
                      _searchQuery = '';
                    });
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildLoadedContent(
    BuildContext context,
    SavedVocabulariesLoaded state,
  ) {
    // Filter by search query
    final filteredList = _searchQuery.isEmpty
        ? state.savedList
        : state.savedList.where((saved) {
            final word = saved.vocabulary.word.toLowerCase();
            final meaning = saved.vocabulary.meaning.toLowerCase();
            final pinyin = (saved.vocabulary.pinyin ?? '').toLowerCase();
            return word.contains(_searchQuery) ||
                meaning.contains(_searchQuery) ||
                pinyin.contains(_searchQuery);
          }).toList();

    if (filteredList.isEmpty) {
      return _buildEmptyState(context, isSearching: _searchQuery.isNotEmpty);
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<SavedVocabularyCubit>().loadSavedVocabularies();
      },
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: filteredList.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final saved = filteredList[index];
          return SavedWordCard(
            savedVocabulary: saved,
            onRemove: () {
              _confirmRemove(context, saved.id);
            },
            onMarkReviewed: () {
              context.read<SavedVocabularyCubit>().markAsReviewed(saved.id);
            },
            onUpdateNotes: (notes) {
              context.read<SavedVocabularyCubit>().updateNotes(
                    savedId: saved.id,
                    notes: notes,
                  );
            },
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, {bool isSearching = false}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isSearching ? Icons.search_off : Icons.bookmark_border,
            size: 80,
            color: AppColors.textSecondary.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text(
            isSearching ? context.l10n.noWordsFound : context.l10n.noSavedWordsYet,
            style: AppThemes.heading3.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isSearching
                ? context.l10n.tryDifferentSearchTerm
                : context.l10n.startSavingWords,
            style: AppThemes.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message, {bool isAuthError = false}) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isAuthError ? Icons.lock_outline : Icons.error_outline,
              size: 80,
              color: isAuthError ? Colors.orange : Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              isAuthError ? context.l10n.authenticationRequired : context.l10n.oopsSomethingWentWrong,
              style: AppThemes.heading3.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              style: AppThemes.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            if (isAuthError)
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                  // Navigate to login
                  // context.push('/login');
                },
                icon: const Icon(Icons.login),
                label: const Text('Go to Login'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              )
            else
              ElevatedButton.icon(
                onPressed: () {
                  context.read<SavedVocabularyCubit>().loadSavedVocabularies();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A90E2),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _confirmRemove(BuildContext context, int savedId) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Remove Word'),
        content: const Text('Are you sure you want to remove this word from your saved list?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<SavedVocabularyCubit>().removeSavedVocabulary(savedId);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }

  void _showStatistics(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: context.read<SavedVocabularyCubit>(),
        child: const SavedWordsStatistics(),
      ),
    );
  }
}

