import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/helpers/image_url_helper.dart';
import 'package:tourist_app/core/widgets/favorite_icon_button.dart';
import 'package:tourist_app/features/guides/data/models/guide_model.dart';

class GuideCardImage extends StatelessWidget {
  final GuideModel guide;

  const GuideCardImage({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(17.r),
      child: SizedBox(
        width: 112.w,
        height: 154.h,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: ImageUrlHelper.fixUrl(guide.profileImageUrl) ?? '',
              fit: BoxFit.cover,
              placeholder: (_, _) => Container(
                color: scheme.surfaceContainerHighest,
                child: Icon(
                  Icons.person_outline_rounded,
                  size: 38.sp,
                  color: scheme.onSurfaceVariant,
                ),
              ),
              errorWidget: (_, _, _) => Container(
                color: scheme.surfaceContainerHighest,
                child: Icon(
                  Icons.person_outline_rounded,
                  size: 38.sp,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),

            Positioned(
              top: 7.h,
              right: 7.w,
              child: FavoriteIconButton(
                entityId: guide.id,
                entityType: 'Guide',
                overlay: true,
              ),
            ),

            Positioned(
              bottom: 8.h,
              left: 8.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: scheme.surface.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.star_rounded,
                      color: scheme.tertiary,
                      size: 15.sp,
                    ),
                    SizedBox(width: 3.w),
                    Text(
                      guide.averageRating.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w800,
                        color: scheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
