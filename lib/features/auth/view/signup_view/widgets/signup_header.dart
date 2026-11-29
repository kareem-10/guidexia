import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignupHeader extends StatelessWidget {
  const SignupHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Guidexia brand
        Row(
          children: [
            Container(
              height: 42.w,
              width: 42.w,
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
            SizedBox(width: 11.w),
            Text(
              'Guidexia',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),

        SizedBox(height: 22.h),

        // Hero section
        ClipRRect(
          borderRadius: BorderRadius.circular(26.r),
          child: Container(
            width: double.infinity,
            height: 205.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colors.primary, colors.tertiary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -35.w,
                  top: -55.h,
                  child: _DecorativeCircle(size: 160.w),
                ),
                Positioned(
                  right: 45.w,
                  bottom: -75.h,
                  child: _DecorativeCircle(size: 140.w),
                ),
                Positioned(
                  right: 30.w,
                  top: 25.h,
                  child: Icon(
                    Icons.flight_takeoff_rounded,
                    size: 34.sp,
                    color: Colors.white.withValues(alpha: 0.25),
                  ),
                ),
                Positioned(
                  right: 85.w,
                  bottom: 28.h,
                  child: Icon(
                    Icons.location_on_rounded,
                    size: 25.sp,
                    color: Colors.white.withValues(alpha: 0.3),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 22.w,
                    vertical: 23.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 11.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(30.r),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Text(
                          'YOUR JOURNEY STARTS HERE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      SizedBox(height: 15.h),
                      Text(
                        'Explore the world,\none account away.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 25.sp,
                          height: 1.2,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                      ),
                      SizedBox(height: 9.h),
                      Text(
                        'Create your account and make every trip memorable.',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 11.sp,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _DecorativeCircle extends StatelessWidget {
  final double size;

  const _DecorativeCircle({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.10),
          width: 1.5,
        ),
        color: Colors.white.withValues(alpha: 0.035),
      ),
    );
  }
}
