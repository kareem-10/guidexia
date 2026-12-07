import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tourist_app/core/di/dependancy_injection.dart';
import 'package:tourist_app/core/helpers/image_url_helper.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/core/widgets/favorite_icon_button.dart';
import 'package:tourist_app/features/explore/data/models/place_model.dart';
import 'package:tourist_app/features/place_details/view/place_details_screen.dart';
import 'package:tourist_app/features/place_details/view_model/cubit/place_details_cubit.dart';

class PlaceCard extends StatefulWidget {
  final PlaceModel place;

  const PlaceCard({super.key, required this.place});

  @override
  State<PlaceCard> createState() => _PlaceCardState();
}

class _PlaceCardState extends State<PlaceCard> {
  bool _isPressed = false;

  void _openDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) =>
              getIt<PlaceDetailsCubit>()..getActivities(widget.place.id),
          child: PlaceDetailsScreen(place: widget.place),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final place = widget.place;

    final imageUrl = place.thumbnailUrl.isNotEmpty
        ? place.thumbnailUrl
        : place.imageUrl;

    final fixedImageUrl = ImageUrlHelper.fixUrl(imageUrl);

    return Material(
      color: scheme.surface,
      elevation: 5,
      shadowColor: Colors.black.withValues(alpha: 0.20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22.r),
        side: BorderSide(
          color: scheme.outline.withValues(alpha: 0.12),
          width: 0.7,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: _openDetails,
        onTapDown: (_) {
          setState(() => _isPressed = true);
        },
        onTapUp: (_) {
          setState(() => _isPressed = false);
        },
        onTapCancel: () {
          setState(() => _isPressed = false);
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Animated background image
            if (fixedImageUrl != null && fixedImageUrl.isNotEmpty)
              AnimatedScale(
                scale: _isPressed ? 1.07 : 1.0,
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                child: CachedNetworkImage(
                  imageUrl: fixedImageUrl,
                  fit: BoxFit.cover,
                  fadeInDuration: const Duration(milliseconds: 350),
                  placeholder: (_, _) => const _ImageFallback(),
                  errorWidget: (_, _, _) => const _ImageFallback(),
                ),
              )
            else
              const _ImageFallback(),

            // Image gradient
            const _CardGradient(),

            // Category badge
            Positioned(
              top: 12.h,
              left: 11.w,
              child: _GlassBadge(
                child: Text(
                  _displayCategory(place.category),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.1,
                  ),
                ),
              ),
            ),

            // Favorite button
            Positioned(
              top: 8.h,
              right: 8.w,
              child: FavoriteIconButton(
                entityId: place.id,
                entityType: 'Place',
              ),
            ),

            // Rating badge
            Positioned(
              top: 54.h,
              left: 11.w,
              child: _GlassBadge(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.star_rounded,
                      color: const Color(0xFFFFC857),
                      size: 14.sp,
                    ),
                    horizontalSpace(4),
                    Text(
                      place.averageRating.toStringAsFixed(1),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Place information
            Positioned(
              bottom: 14.h,
              left: 12.w,
              right: 11.w,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                      letterSpacing: -0.2,
                    ),
                  ),
                  verticalSpace(8),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: Colors.white.withValues(alpha: 0.9),
                        size: 14.sp,
                      ),
                      horizontalSpace(4),
                      Expanded(
                        child: Text(
                          '${place.city}, ${place.country}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _displayCategory(String category) {
    switch (category) {
      case 'CoastalEscape':
        return 'Coastal Escape';
      case 'Cultural':
        return 'Culture';
      case 'Historic':
        return 'History';
      default:
        return category;
    }
  }
}

class _CardGradient extends StatelessWidget {
  const _CardGradient();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0.0, 0.30, 0.58, 1.0],
          colors: [
            Colors.black.withValues(alpha: 0.30),
            Colors.transparent,
            Colors.black.withValues(alpha: 0.30),
            Colors.black.withValues(alpha: 0.88),
          ],
        ),
      ),
    );
  }
}

class _ImageFallback extends StatelessWidget {
  const _ImageFallback();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            scheme.surfaceContainerHighest,
            scheme.surface,
            scheme.surfaceContainerHighest,
          ],
        ),
      ),
      child: Center(
        child: Icon(
          Icons.landscape_rounded,
          size: 38.sp,
          color: scheme.onSurfaceVariant.withValues(alpha: 0.45),
        ),
      ),
    );
  }
}

class _GlassBadge extends StatelessWidget {
  final Widget child;

  const _GlassBadge({required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(11.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 9, sigmaY: 9),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.13),
            borderRadius: BorderRadius.circular(11.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.27),
              width: 0.8,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
