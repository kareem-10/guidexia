import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tourist_app/core/helpers/spacing.dart';

class GuidesShimmer extends StatelessWidget {
  const GuidesShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final baseColor = isDark
        ? const Color(0xFF303030)
        : const Color(0xFFE7EAEC);

    final highlightColor = isDark
        ? const Color(0xFF424242)
        : const Color(0xFFF7F8F9);

    return ListView.separated(
      padding: EdgeInsets.fromLTRB(18.w, 0, 18.w, 20.h),
      itemCount: 4,
      separatorBuilder: (_, _) => verticalSpace(12),
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: baseColor,
          highlightColor: highlightColor,
          child: Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 82.w,
                  height: 100.h,
                  decoration: BoxDecoration(
                    color: baseColor,
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                ),

                horizontalSpace(12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _placeholder(width: 125.w, height: 14.h),
                      verticalSpace(10),
                      _placeholder(width: 95.w, height: 10.h),
                      verticalSpace(10),
                      _placeholder(width: 75.w, height: 11.h),
                      verticalSpace(10),
                      _placeholder(width: 110.w, height: 10.h),
                      verticalSpace(12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _placeholder(width: 75.w, height: 10.h),
                          _placeholder(width: 48.w, height: 13.h),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _placeholder({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
    );
  }
}
