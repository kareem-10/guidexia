import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tourist_app/core/helpers/spacing.dart';

class ChatHistoryDrawer extends StatelessWidget {
  final VoidCallback onNewChat;
  final VoidCallback onPlanTrip;

  const ChatHistoryDrawer({
    super.key,
    required this.onNewChat,
    required this.onPlanTrip,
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
              Row(
                children: [
                  Container(
                    width: 42.w,
                    height: 42.w,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [colors.primary, colors.tertiary],
                      ),
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Icon(
                      Icons.auto_awesome_rounded,
                      color: colors.onPrimary,
                      size: 22.sp,
                    ),
                  ),
                  horizontalSpace(11),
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
              ),

              verticalSpace(26),

              _DrawerAction(
                icon: Icons.add_rounded,
                title: 'New Chat',
                subtitle: 'Start a fresh conversation',
                onTap: onNewChat,
                highlighted: true,
              ),

              verticalSpace(10),

              _DrawerAction(
                icon: Icons.map_outlined,
                title: 'Plan a Trip',
                subtitle: 'Create your travel itinerary',
                onTap: onPlanTrip,
              ),

              verticalSpace(28),

              Row(
                children: [
                  Icon(
                    Icons.history_rounded,
                    size: 19.sp,
                    color: colors.onSurface,
                  ),
                  horizontalSpace(9),
                  Text(
                    'Recent conversations',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),

              verticalSpace(14),

              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 68.w,
                        height: 68.w,
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerHigh,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.chat_bubble_outline_rounded,
                          size: 29.sp,
                          color: colors.onSurfaceVariant.withValues(alpha: 0.7),
                        ),
                      ),
                      verticalSpace(15),
                      Text(
                        'No conversations yet',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      verticalSpace(6),
                      Text(
                        'Your recent chats will appear here.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Divider(color: colors.outlineVariant.withValues(alpha: 0.5)),

              verticalSpace(8),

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
}

class _DrawerAction extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool highlighted;

  const _DrawerAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: highlighted
          ? colors.primary.withValues(alpha: 0.09)
          : colors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(17.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 14.h),
          child: Row(
            children: [
              Container(
                width: 42.w,
                height: 42.w,
                decoration: BoxDecoration(
                  color: highlighted
                      ? colors.primary.withValues(alpha: 0.13)
                      : colors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(13.r),
                ),
                child: Icon(
                  icon,
                  color: highlighted ? colors.primary : colors.onSurface,
                  size: 21.sp,
                ),
              ),
              horizontalSpace(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    verticalSpace(3),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 13.sp,
                color: colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
