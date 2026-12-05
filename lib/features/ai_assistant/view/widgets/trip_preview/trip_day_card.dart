import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tourist_app/features/ai_assistant/data/models/generated_day_model.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/trip_preview/trip_activity_card.dart';

class TripDayCard extends StatelessWidget {
  final GeneratedDayModel day;

  const TripDayCard({super.key, required this.day});

  String _formatDate(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${date.day} ${months[date.month - 1]}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(15.w, 16.h, 15.w, 13.h),
            child: Row(
              children: [
                Container(
                  width: 45.w,
                  height: 45.w,
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  child: Center(
                    child: Text(
                      '${day.dayNumber}',
                      style: TextStyle(
                        color: colors.onPrimary,
                        fontSize: 19.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 12.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        day.dayTitle?.trim().isNotEmpty == true
                            ? day.dayTitle!
                            : 'Day ${day.dayNumber}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        _formatDate(day.date),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 7.h,
                  ),
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.09),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    '${day.items.length} activities',
                    style: TextStyle(
                      color: colors.primary,
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Divider(
            height: 1,
            color: colors.outlineVariant.withValues(alpha: 0.4),
          ),

          if (day.items.isEmpty)
            Padding(
              padding: EdgeInsets.all(18.r),
              child: Center(
                child: Text(
                  'No activities available for this day.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            )
          else
            Padding(
              padding: EdgeInsets.fromLTRB(13.w, 12.h, 13.w, 13.h),
              child: Column(
                children: [
                  for (int i = 0; i < day.items.length; i++)
                    TripActivityCard(
                      item: day.items[i],
                      isLast: i == day.items.length - 1,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
