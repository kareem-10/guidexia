import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ExploreShimmer extends StatelessWidget {
  const ExploreShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = scheme.brightness == Brightness.dark;

    final base = isDark
        ? scheme.surfaceContainerHighest
        : const Color(0xFFE5E9EC);

    final highlight = isDark
        ? scheme.surfaceContainerHighest.withValues(alpha: 0.55)
        : const Color(0xFFF8FAFB);

    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth - 13.w) / 2;

        return Shimmer.fromColors(
          baseColor: base,
          highlightColor: highlight,
          period: const Duration(milliseconds: 1400),
          child: Padding(
            padding: EdgeInsets.only(top: 3.h, bottom: 100.h),
            child: Wrap(
              spacing: 13.w,
              runSpacing: 16.h,
              children: List.generate(
                6,
                (index) => SizedBox(
                  width: itemWidth,
                  child: AspectRatio(
                    aspectRatio: 0.70,
                    child: Container(
                      decoration: BoxDecoration(
                        color: scheme.surface,
                        borderRadius: BorderRadius.circular(22.r),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
