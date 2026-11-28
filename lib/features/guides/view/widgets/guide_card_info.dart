import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/features/guides/data/models/guide_model.dart';

class GuideCardInfo extends StatelessWidget {
  final GuideModel guide;

  const GuideCardInfo({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 154.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  guide.fullName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w800,
                    color: scheme.onSurface,
                  ),
                ),
              ),
              if (guide.isVerified) ...[
                horizontalSpace(4),
                Icon(
                  Icons.verified_rounded,
                  color: scheme.primary,
                  size: 17.sp,
                ),
              ],
            ],
          ),

          verticalSpace(7),

          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 15.sp,
                color: scheme.onSurfaceVariant,
              ),
              horizontalSpace(3),
              Expanded(
                child: Text(
                  guide.location.isEmpty
                      ? 'Location not provided'
                      : guide.location,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),

          verticalSpace(11),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: scheme.primaryContainer.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(9.r),
            ),
            child: Text(
              guide.specialties.isEmpty ? 'Tour Guide' : guide.specialties,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
                color: scheme.primary,
              ),
            ),
          ),

          const Spacer(),

          Row(
            children: [
              Icon(
                Icons.work_outline_rounded,
                size: 14.sp,
                color: scheme.onSurfaceVariant,
              ),
              horizontalSpace(4),
              Expanded(
                child: Text(
                  '${guide.experienceYears} years experience',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),

          verticalSpace(7),

          Row(
            children: [
              Text(
                '\$${guide.pricePerPerson.toStringAsFixed(0)}',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w900,
                  color: scheme.primary,
                ),
              ),
              horizontalSpace(3),
              Text(
                '/ person',
                style: TextStyle(
                  fontSize: 10.sp,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
