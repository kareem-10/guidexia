import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tourist_app/core/helpers/spacing.dart';

class ChatSessionTile extends StatelessWidget {
  final String title;
  final String? lastMessage;
  final String date;
  final bool isSelected;
  final bool isLoading;
  final VoidCallback onTap;

  const ChatSessionTile({
    super.key,
    required this.title,
    required this.lastMessage,
    required this.date,
    required this.isSelected,
    required this.isLoading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Material(
      color: isSelected
          ? colors.primary.withValues(alpha: 0.10)
          : colors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(14.r),
      child: InkWell(
        onTap: isLoading ? null : onTap,
        borderRadius: BorderRadius.circular(14.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          child: Row(
            children: [
              Icon(
                Icons.chat_outlined,
                size: 20.sp,
                color: isSelected ? colors.primary : colors.onSurfaceVariant,
              ),

              horizontalSpace(11),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: isSelected ? colors.primary : null,
                      ),
                    ),

                    if (lastMessage?.trim().isNotEmpty == true) ...[
                      verticalSpace(4),
                      Text(
                        lastMessage!.trim(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          fontSize: 11.sp,
                        ),
                      ),
                    ],

                    verticalSpace(5),

                    Text(
                      date,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),
              ),

              if (isSelected)
                Icon(
                  Icons.check_circle_rounded,
                  color: colors.primary,
                  size: 18.sp,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
