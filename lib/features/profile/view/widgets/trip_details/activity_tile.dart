import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/features/profile/data/models/trip_model.dart';
import 'package:tourist_app/features/profile/view/widgets/trip_details/trip_details_helpers.dart';

class ActivityTile extends StatelessWidget {
  final TripItineraryItemModel item;
  final bool isLast;

  const ActivityTile({super.key, required this.item, required this.isLast});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 30.w,
            child: Column(
              children: [
                Container(
                  width: 30.w,
                  height: 30.w,
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    TripDetailsHelpers.activityIcon(
                      item.iconType,
                      item.itemType,
                    ),
                    color: scheme.primary,
                    size: 15.sp,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.5,
                      margin: EdgeInsets.symmetric(vertical: 4.h),
                      color: scheme.outlineVariant,
                    ),
                  ),
              ],
            ),
          ),
          horizontalSpace(10),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (item.startTime.isNotEmpty)
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.secondaryContainer.withValues(
                          alpha: 0.55,
                        ),
                        borderRadius: BorderRadius.circular(7.r),
                      ),
                      child: Text(
                        item.startTime,
                        style: TextStyle(
                          color: scheme.onSecondaryContainer,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  verticalSpace(6),
                  Text(
                    item.title,
                    style: TextStyle(
                      color: scheme.onSurface,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  if (item.itemType.isNotEmpty) ...[
                    verticalSpace(4),
                    Text(
                      item.itemType,
                      style: TextStyle(
                        color: scheme.primary,
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                  if (item.description.isNotEmpty) ...[
                    verticalSpace(5),
                    Text(
                      item.description,
                      style: TextStyle(
                        color: scheme.onSurfaceVariant,
                        fontSize: 11.sp,
                        height: 1.5,
                      ),
                    ),
                  ],
                  if (item.estimatedCost != null) ...[
                    verticalSpace(7),
                    Row(
                      children: [
                        Icon(
                          Icons.payments_outlined,
                          size: 13.sp,
                          color: scheme.onSurfaceVariant,
                        ),
                        horizontalSpace(4),
                        Text(
                          'Estimated cost: ${item.estimatedCost}',
                          style: TextStyle(
                            color: scheme.onSurfaceVariant,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
