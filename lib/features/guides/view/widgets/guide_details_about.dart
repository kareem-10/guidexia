import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/features/guides/data/models/guide_model.dart';
import 'package:tourist_app/features/guides/view/widgets/details/guide_bio_section.dart';
import 'package:tourist_app/features/guides/view/widgets/details/guide_stats.dart';
import 'package:tourist_app/features/guides/view/widgets/details/guide_tags_section.dart';
import 'package:tourist_app/features/reviews/view/reviews_section.dart';

class GuideDetailsAbout extends StatelessWidget {
  final GuideModel guide;

  const GuideDetailsAbout({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(18.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GuideStats(guide: guide),

          verticalSpace(24),

          GuideBioSection(guide: guide),

          if (guide.specialties.trim().isNotEmpty) ...[
            verticalSpace(24),
            GuideTagsSection(title: 'Specialties', values: guide.specialties),
          ],

          if (guide.languages.trim().isNotEmpty) ...[
            verticalSpace(24),
            GuideTagsSection(title: 'Languages', values: guide.languages),
          ],

          verticalSpace(24),

          ReviewsSection(referenceType: 'Guide', referenceId: guide.id),

          verticalSpace(70),
        ],
      ),
    );
  }
}
