import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/helpers/spacing.dart';

class GuideTagsSection extends StatelessWidget {
  final String title;
  final String values;

  const GuideTagsSection({
    super.key,
    required this.title,
    required this.values,
  });

  List<String> _splitValues() {
    return values
        .split(RegExp(r'[,;|]'))
        .map((value) => value.trim())
        .where((value) => value.isNotEmpty)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final items = _splitValues();

    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 17.sp,
            color: scheme.onSurface,
            fontWeight: FontWeight.w800,
          ),
        ),
        verticalSpace(10),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: items.map((item) {
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLow,
                border: Border.all(color: scheme.outlineVariant),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                item,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
