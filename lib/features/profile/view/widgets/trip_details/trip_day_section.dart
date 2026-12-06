import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/features/profile/data/models/trip_model.dart';
import 'package:tourist_app/features/profile/view/widgets/trip_details/trip_details_helpers.dart';
import 'activity_tile.dart';

class TripDaySection extends StatelessWidget {
  final TripDayModel day;

  const TripDaySection({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 43.w,
                height: 43.w,
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  TripDetailsHelpers.dayIcon(day),
                  color: scheme.primary,
                  size: 23.sp,
                ),
              ),

              horizontalSpace(11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      day.dayTitle.isEmpty
                          ? 'Day ${day.dayNumber}'
                          : day.dayTitle,
                      style: TextStyle(
                        color: scheme.onSurface,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    verticalSpace(4),
                    Text(
                      TripDetailsHelpers.formatDate(day.date),
                      style: TextStyle(
                        color: scheme.onSurfaceVariant,
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  '${day.itineraryItems.length} activities',
                  style: TextStyle(
                    color: scheme.primary,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          verticalSpace(18),
          if (day.itineraryItems.isEmpty)
            Text(
              'No activities planned for this day.',
              style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 11.sp),
            )
          else
            ...day.itineraryItems.asMap().entries.map(
              (entry) => ActivityTile(
                item: entry.value,
                isLast: entry.key == day.itineraryItems.length - 1,
              ),
            ),
        ],
      ),
    );
  }
}
