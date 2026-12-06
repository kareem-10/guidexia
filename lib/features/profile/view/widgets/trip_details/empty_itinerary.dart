import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/helpers/spacing.dart';

class EmptyItinerary extends StatelessWidget {
  const EmptyItinerary({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(25.w),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Column(
        children: [
          Icon(
            Icons.event_note_rounded,
            size: 38.sp,
            color: scheme.onSurfaceVariant,
          ),
          verticalSpace(10),
          Text(
            'No itinerary details available',
            style: TextStyle(
              color: scheme.onSurface,
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          verticalSpace(5),
          Text(
            'The trip is saved, but no daily activities were returned.',
            textAlign: TextAlign.center,
            style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 10.sp),
          ),
        ],
      ),
    );
  }
}
