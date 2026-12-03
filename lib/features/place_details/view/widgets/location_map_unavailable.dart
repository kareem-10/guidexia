import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocationMapUnavailable extends StatelessWidget {
  const LocationMapUnavailable({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      height: 245.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.location_off_rounded,
            size: 36.sp,
            color: colors.onSurfaceVariant,
          ),
          SizedBox(height: 10.h),
          Text(
            'Location unavailable',
            style: TextStyle(color: colors.onSurface, fontSize: 14.sp),
          ),
        ],
      ),
    );
  }
}
