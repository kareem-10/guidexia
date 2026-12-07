import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/chat_session_tile.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/drawer_action.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/history_message.dart';

import 'package:tourist_app/features/ai_assistant/view_model/cubit/ai_cubit.dart';
import 'package:tourist_app/features/ai_assistant/view_model/cubit/ai_state.dart';

class ChatHistoryDrawer extends StatelessWidget {
  final VoidCallback onNewChat;
  final VoidCallback onPlanTrip;
  final ValueChanged<int> onSelectSession;

  const ChatHistoryDrawer({
    super.key,
    required this.onNewChat,
    required this.onPlanTrip,
    required this.onSelectSession,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Drawer(
      width: MediaQuery.sizeOf(context).width * 0.84,
      backgroundColor: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(18.w, 18.h, 18.w, 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),

              SizedBox(height: 26.h),

              DrawerAction(
                icon: Icons.add_rounded,
                title: 'New Chat',
                subtitle: 'Start a fresh conversation',
                onTap: onNewChat,
                highlighted: true,
              ),

              SizedBox(height: 10.h),

              DrawerAction(
                icon: Icons.map_outlined,
                title: 'Plan a Trip',
                subtitle: 'Create your travel itinerary',
                onTap: onPlanTrip,
              ),

              SizedBox(height: 28.h),

              _buildHistoryHeader(context),

              SizedBox(height: 8.h),

              Expanded(child: _buildHistoryList()),

              Divider(color: colors.outlineVariant.withValues(alpha: 0.5)),

              SizedBox(height: 8.h),

              Text(
                'GUIDEXIA AI',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      children: [
        Container(
          width: 42.w,
          height: 42.w,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [colors.primary, colors.tertiary]),
            borderRadius: BorderRadius.circular(14.r),
          ),
          child: Icon(
            Icons.auto_awesome_rounded,
            color: colors.onPrimary,
            size: 22.sp,
          ),
        ),
        SizedBox(width: 11.w),
        Expanded(
          child: Text(
            'Your AI assistant',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close_rounded),
        ),
      ],
    );
  }

  Widget _buildHistoryHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      children: [
        Icon(Icons.history_rounded, size: 19.sp, color: colors.onSurface),
        SizedBox(width: 9.w),
        Text(
          'Recent conversations',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const Spacer(),
        IconButton(
          visualDensity: VisualDensity.compact,
          tooltip: 'Refresh',
          onPressed: () {
            context.read<AiCubit>().loadChatSessions(force: true);
          },
          icon: Icon(
            Icons.refresh_rounded,
            size: 19.sp,
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryList() {
    return BlocBuilder<AiCubit, AiState>(
      builder: (context, state) {
        if (state.isLoadingSessions && state.chatSessions.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.errorMessage != null && state.chatSessions.isEmpty) {
          return HistoryMessage(
            icon: Icons.cloud_off_rounded,
            title: 'Could not load conversations',
            subtitle: state.errorMessage!,
            actionText: 'Try again',
            onAction: () {
              context.read<AiCubit>().loadChatSessions(force: true);
            },
          );
        }

        if (state.chatSessions.isEmpty) {
          return const HistoryMessage(
            icon: Icons.chat_bubble_outline_rounded,
            title: 'No conversations yet',
            subtitle: 'Your recent chats will appear here.',
          );
        }

        return ListView.separated(
          padding: EdgeInsets.only(bottom: 12.h),
          itemCount: state.chatSessions.length,
          separatorBuilder: (_, _) => SizedBox(height: 7.h),
          itemBuilder: (context, index) {
            final session = state.chatSessions[index];

            final title = session.title?.trim().isNotEmpty == true
                ? session.title!.trim()
                : 'Untitled conversation';

            return ChatSessionTile(
              title: title,
              lastMessage: session.lastMessage,
              date: _formatDate(session.updatedAt),
              isSelected: state.sessionId == session.id,
              isLoading: state.isLoadingHistory,
              onTap: () => onSelectSession(session.id),
            );
          },
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);

    if (target == today) return 'Today';

    if (target == today.subtract(const Duration(days: 1))) {
      return 'Yesterday';
    }

    return '${date.day}/${date.month}/${date.year}';
  }
}
