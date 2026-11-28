import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class GuideDetailsLoading extends StatelessWidget {
  const GuideDetailsLoading({super.key});

  Widget _placeholder(double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Shimmer.fromColors(
        baseColor: isDark ? const Color(0xFF2C2C2C) : const Color(0xFFE7EAEC),
        highlightColor: isDark
            ? const Color(0xFF3A3A3A)
            : const Color(0xFFF7F8F9),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(height: 340.h, color: Colors.white),
            ),
            SliverPadding(
              padding: EdgeInsets.all(18.w),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  Container(
                    padding: EdgeInsets.all(18.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18.r),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              _placeholder(45.w, 22.h),
                              SizedBox(height: 8.h),
                              _placeholder(65.w, 12.h),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              _placeholder(45.w, 22.h),
                              SizedBox(height: 8.h),
                              _placeholder(65.w, 12.h),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              _placeholder(45.w, 22.h),
                              SizedBox(height: 8.h),
                              _placeholder(65.w, 12.h),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 28.h),
                  _placeholder(120.w, 20.h),
                  SizedBox(height: 14.h),
                  _placeholder(double.infinity, 13.h),
                  SizedBox(height: 9.h),
                  _placeholder(double.infinity, 13.h),
                  SizedBox(height: 9.h),
                  _placeholder(220.w, 13.h),
                  SizedBox(height: 28.h),
                  _placeholder(110.w, 20.h),
                  SizedBox(height: 14.h),
                  Wrap(
                    spacing: 10.w,
                    runSpacing: 10.h,
                    children: List.generate(4, (_) => _placeholder(75.w, 34.h)),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
