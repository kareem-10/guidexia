import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ExploreShimmer extends StatelessWidget {
  const ExploreShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final base = scheme.brightness == Brightness.dark
        ? const Color(0xFF292929)
        : const Color(0xFFE5E8EB);

    final highlight = scheme.brightness == Brightness.dark
        ? const Color(0xFF3A3A3A)
        : const Color(0xFFF7F8FA);

    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth - 13.w) / 2;

        return Shimmer.fromColors(
          baseColor: base,
          highlightColor: highlight,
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
