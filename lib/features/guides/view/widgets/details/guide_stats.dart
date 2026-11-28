import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/features/guides/data/models/guide_model.dart';
import 'package:tourist_app/features/guides/view/widgets/state_widget.dart';

class GuideStats extends StatelessWidget {
  final GuideModel guide;

  const GuideStats({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 17.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Row(
        children: [
          StatWidget(
            value: '${guide.experienceYears} yrs',
            label: 'Experience',
          ),
          StatWidget(value: '${guide.reviewCount}', label: 'Reviews'),
          StatWidget(value: '${guide.happyTravelers}', label: 'Travelers'),
        ],
      ),
    );
  }
}
