import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/features/guides/data/models/guide_model.dart';
import 'package:tourist_app/features/guides/view/widgets/guide_card.dart';
import 'package:tourist_app/features/guides/view/widgets/guides_results_header.dart';

class GuidesList extends StatelessWidget {
  final List<GuideModel> guides;

  const GuidesList({super.key, required this.guides});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GuidesResultsHeader(count: guides.length),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: 75.h),
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 20),
              itemCount: guides.length,
              separatorBuilder: (_, _) => verticalSpace(12),
              itemBuilder: (context, index) {
                return GuideCard(guide: guides[index]);
              },
            ),
          ),
        ),
      ],
    );
  }
}
