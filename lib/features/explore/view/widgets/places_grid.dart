import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'package:tourist_app/features/explore/data/models/place_model.dart';
import 'package:tourist_app/features/explore/view/widgets/place_card.dart';

class PlacesGrid extends StatelessWidget {
  final PagingState<int, PlaceModel> pagingState;
  final VoidCallback fetchNextPage;

  const PlacesGrid({
    super.key,
    required this.pagingState,
    required this.fetchNextPage,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SliverPadding(
      padding: EdgeInsets.only(top: 3.h, bottom: 100.h),
      sliver: PagedSliverGrid<int, PlaceModel>(
        state: pagingState,
        fetchNextPage: fetchNextPage,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 13.w,
          mainAxisSpacing: 16.h,
          childAspectRatio: 0.70,
        ),
        builderDelegate: PagedChildBuilderDelegate<PlaceModel>(
          itemBuilder: (context, place, index) {
            return PlaceCard(place: place);
          },
          noItemsFoundIndicatorBuilder: (context) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 45.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.all(18.r),
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: 0.09),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.travel_explore_rounded,
                      size: 36.sp,
                      color: colors.primary,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'No places found',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    'Try searching for another destination.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
