import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/features/guides/data/models/guide_model.dart';
import 'package:tourist_app/features/guides/view/screens/guide_details_screen.dart';
import 'package:tourist_app/features/guides/view/widgets/guide_card_image.dart';
import 'package:tourist_app/features/guides/view/widgets/guide_card_info.dart';

class GuideCard extends StatelessWidget {
  final GuideModel guide;

  const GuideCard({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Material(
      color: scheme.surface,
      borderRadius: BorderRadius.circular(22.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(22.r),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => GuideDetailsScreen(guideId: guide.id),
          ),
        ),
        child: Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22.r),
            border: Border.all(
              color: scheme.outlineVariant.withValues(alpha: 0.65),
            ),
          ),
          child: Row(
            children: [
              GuideCardImage(guide: guide),
              SizedBox(width: 14.w),
              Expanded(child: GuideCardInfo(guide: guide)),
            ],
          ),
        ),
      ),
    );
  }
}
