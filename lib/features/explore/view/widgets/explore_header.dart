import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExploreHeader extends StatelessWidget {
  const ExploreHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Explore the world.',
          style: textTheme.headlineMedium?.copyWith(
            fontSize: 25.sp,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.7,
            height: 1.15,
          ),
        ),
        SizedBox(height: 3.h),
        Text(
          'Find your next unforgettable destination.',
          style: textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            fontSize: 11.sp,
            height: 1.3,
          ),
        ),
      ],
    );
  }
}
