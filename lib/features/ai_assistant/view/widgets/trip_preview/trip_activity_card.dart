import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tourist_app/features/ai_assistant/data/models/generated_item_model.dart';

class TripActivityCard extends StatelessWidget {
  final GeneratedItemModel item;
  final bool isLast;

  const TripActivityCard({super.key, required this.item, required this.isLast});

  IconData _getIcon(String? type) {
    switch (type?.toLowerCase().trim()) {
      case 'food':
      case 'restaurant':
      case 'dining':
        return Icons.restaurant_rounded;

      case 'museum':
      case 'culture':
      case 'history':
        return Icons.museum_rounded;

      case 'shopping':
        return Icons.shopping_bag_rounded;

      case 'beach':
        return Icons.beach_access_rounded;

      case 'nature':
      case 'park':
        return Icons.park_rounded;

      case 'transport':
      case 'travel':
        return Icons.directions_car_rounded;

      case 'hotel':
      case 'stay':
      case 'accommodation':
        return Icons.hotel_rounded;

      case 'adventure':
      case 'activity':
        return Icons.hiking_rounded;

      case 'sightseeing':
      case 'landmark':
        return Icons.location_city_rounded;

      case 'religious':
        return Icons.account_balance_rounded;

      case 'relax':
      case 'leisure':
        return Icons.spa_rounded;

      default:
        return Icons.place_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 53.w,
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.09),
                    borderRadius: BorderRadius.circular(9.r),
                  ),
                  child: Text(
                    item.time.isEmpty ? '--:--' : item.time,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: colors.primary,
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),

                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.5,
                      margin: EdgeInsets.symmetric(vertical: 5.h),
                      color: colors.outlineVariant.withValues(alpha: 0.7),
                    ),
                  ),
              ],
            ),
          ),

          SizedBox(width: 8.w),

          Expanded(
            child: Container(
              margin: EdgeInsets.only(bottom: isLast ? 0 : 11.h),
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: colors.outlineVariant.withValues(alpha: 0.4),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 39.w,
                    height: 39.w,
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(
                      _getIcon(item.iconType),
                      color: colors.primary,
                      size: 20.sp,
                    ),
                  ),

                  SizedBox(width: 10.w),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 12.sp,
                          ),
                        ),

                        if (item.description?.trim().isNotEmpty == true) ...[
                          SizedBox(height: 5.h),
                          Text(
                            item.description!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                              height: 1.45,
                              fontSize: 10.sp,
                            ),
                          ),
                        ],

                        if (item.estimatedCost != null) ...[
                          SizedBox(height: 8.h),
                          Row(
                            children: [
                              Icon(
                                Icons.payments_outlined,
                                color: colors.primary,
                                size: 14.sp,
                              ),
                              SizedBox(width: 5.w),
                              Text(
                                item.estimatedCost!.toStringAsFixed(2),
                                style: TextStyle(
                                  color: colors.primary,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
