import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tourist_app/core/helpers/spacing.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Brand
        Row(
          children: [
            Container(
              width: 42.w,
              height: 42.w,
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Icon(
                Icons.travel_explore_rounded,
                color: colors.onPrimary,
                size: 25.sp,
              ),
            ),
            horizontalSpace(10),
            Text(
              'Guidexia',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),

        verticalSpace(26),

        // Hero section
        Container(
          width: double.infinity,
          height: 205.h,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26.r),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [colors.primary, colors.tertiary],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -35.w,
                top: -65.h,
                child: _CircleDecoration(size: 190.w),
              ),
              Positioned(
                right: 35.w,
                bottom: -90.h,
                child: _CircleDecoration(size: 170.w),
              ),

              Positioned(
                right: 28.w,
                top: 24.h,
                child: Transform.rotate(
                  angle: -0.35,
                  child: Icon(
                    Icons.flight_rounded,
                    color: Colors.white.withValues(alpha: 0.9),
                    size: 42.sp,
                  ),
                ),
              ),

              Positioned(
                right: 34.w,
                bottom: 25.h,
                child: Container(
                  padding: EdgeInsets.all(13.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(18.r),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Icon(
                    Icons.location_on_rounded,
                    color: Colors.white,
                    size: 29.sp,
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.all(23.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 11.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.17),
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: Text(
                        'DISCOVER THE WORLD',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.3,
                        ),
                      ),
                    ),
                    verticalSpace(12),
                    Text(
                      'Your next adventure\nstarts here.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25.sp,
                        fontWeight: FontWeight.w800,
                        height: 1.18,
                        letterSpacing: -0.6,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        verticalSpace(28),

        Text(
          'Welcome back',
          style: textTheme.headlineMedium?.copyWith(
            fontSize: 28.sp,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.8,
          ),
        ),

        verticalSpace(8),

        Text(
          'Sign in to continue exploring amazing places.',
          style: textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _CircleDecoration extends StatelessWidget {
  final double size;

  const _CircleDecoration({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.12),
          width: 1.5,
        ),
      ),
    );
  }
}
