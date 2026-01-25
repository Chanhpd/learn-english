import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../commons/app_colors.dart';
import '../../../commons/app_themes.dart';
import '../../../shared/extensions/build_context_ext.dart';
import '../../widgets/chat/history_item.dart';
import 'bloc/chat_cubit.dart';
import 'bloc/chat_state.dart';

/// Page to display chat history
/// Shows all saved conversations with pagination
/// Requires authentication
class ChatHistoryPage extends StatefulWidget {
  const ChatHistoryPage({super.key});

  @override
  State<ChatHistoryPage> createState() => _ChatHistoryPageState();
}

class _ChatHistoryPageState extends State<ChatHistoryPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadHistory();
    _scrollController.addListener(_onScroll);
  }

  void _loadHistory() {
    context.read<ChatCubit>().loadChatHistory();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      // Load more when near bottom
      final state = context.read<ChatCubit>().state;
      if (state is ChatHistoryLoaded && state.hasMore) {
        context.read<ChatCubit>().loadMoreHistory();
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(context.l10n.chatHistory),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          // Clear all history button
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () {
              _showClearAllDialog(context);
            },
            tooltip: context.l10n.clearAll,
          ),
        ],
      ),
      body: BlocConsumer<ChatCubit, ChatState>(
        listener: (context, state) {
          if (state is ChatError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          } else if (state is ChatDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.success,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is ChatHistoryLoading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            );
          }

          if (state is ChatHistoryLoaded) {
            if (state.history.isEmpty) {
              return _buildEmptyState(context);
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<ChatCubit>().refreshHistory();
              },
              color: AppColors.primary,
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(AppThemes.spacing16),
                itemCount: state.history.length + (state.hasMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == state.history.length) {
                    // Loading more indicator
                    return const Padding(
                      padding: EdgeInsets.all(AppThemes.spacing16),
                      child: Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.primary,
                          ),
                        ),
                      ),
                    );
                  }

                  final chatMessage = state.history[index];
                  return ChatHistoryItem(
                    chatMessage: chatMessage,
                    onDelete: () {
                      _showDeleteDialog(context, chatMessage.id!);
                    },
                  );
                },
              ),
            );
          }

          if (state is ChatHistoryLoadingMore) {
            return RefreshIndicator(
              onRefresh: () async {
                context.read<ChatCubit>().refreshHistory();
              },
              color: AppColors.primary,
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(AppThemes.spacing16),
                itemCount: state.currentHistory.length + 1,
                itemBuilder: (context, index) {
                  if (index == state.currentHistory.length) {
                    return const Padding(
                      padding: EdgeInsets.all(AppThemes.spacing16),
                      child: Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.primary,
                          ),
                        ),
                      ),
                    );
                  }

                  final chatMessage = state.currentHistory[index];
                  return ChatHistoryItem(
                    chatMessage: chatMessage,
                    onDelete: () {
                      _showDeleteDialog(context, chatMessage.id!);
                    },
                  );
                },
              ),
            );
          }

          // Default - show empty state or error
          return _buildEmptyState(context);
        },
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppThemes.spacing24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.chat_bubble_outline,
              size: 80,
              color: AppColors.textSecondary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: AppThemes.spacing24),
            Text(
              context.l10n.noHistory,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppThemes.spacing12),
            Text(
              context.l10n.startChatting,
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, int chatId) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.deleteChat),
        content: Text(context.l10n.deleteChatConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(context.l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              context.read<ChatCubit>().deleteChatHistory(chatId);
              Navigator.pop(ctx);
            },
            child: Text(
              context.l10n.delete,
              style: const TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  void _showClearAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.clearAllHistory),
        content: Text(
          context.l10n.clearAllHistoryConfirm,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(context.l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              context.read<ChatCubit>().clearAllHistory();
              Navigator.pop(ctx);
            },
            child: Text(
              context.l10n.clearAll,
              style: const TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}
