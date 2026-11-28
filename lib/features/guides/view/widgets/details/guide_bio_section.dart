import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/features/guides/data/models/guide_model.dart';

class GuideBioSection extends StatelessWidget {
  final GuideModel guide;

  const GuideBioSection({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bio = guide.bio.trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'About ${guide.fullName}',
          style: TextStyle(
            fontSize: 17.sp,
            fontWeight: FontWeight.w800,
            color: scheme.onSurface,
          ),
        ),
        verticalSpace(8),
        Text(
          bio.isEmpty ? 'No introduction available yet.' : bio,
          style: TextStyle(
            color: scheme.onSurfaceVariant,
            height: 1.55,
            fontSize: 14.sp,
          ),
        ),
      ],
    );
  }
}
