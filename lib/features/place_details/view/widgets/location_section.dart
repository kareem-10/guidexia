import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tourist_app/core/helpers/map_launcher_helper.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/features/explore/data/models/place_model.dart';
import 'package:tourist_app/features/place_details/view/widgets/details_section_title.dart';
import 'package:tourist_app/features/place_details/view/widgets/location_info_card.dart';
import 'package:tourist_app/features/place_details/view/widgets/location_map_preview.dart';

class LocationSection extends StatelessWidget {
  final PlaceModel place;

  const LocationSection({super.key, required this.place});

  Future<void> _showMapConfirmation(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final scheme = Theme.of(dialogContext).colorScheme;

        return AlertDialog(
          backgroundColor: scheme.surface,
          elevation: 8,
          shadowColor: Colors.black.withValues(alpha: 0.12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.r),
            side: BorderSide(
              color: scheme.outlineVariant.withValues(alpha: 0.35),
              width: 0.8,
            ),
          ),
          contentPadding: EdgeInsets.fromLTRB(24.w, 26.h, 24.w, 12.h),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 62.w,
                height: 62.w,
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: 0.11),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.directions_rounded,
                  color: scheme.primary,
                  size: 30.sp,
                ),
              ),
              verticalSpace(18),
              Text(
                'Open Maps?',
                style: TextStyle(
                  color: scheme.onSurface,
                  fontSize: 19.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                ),
              ),
              verticalSpace(9),
              Text(
                'You are about to open your maps app to navigate to ${place.name}.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: scheme.onSurfaceVariant,
                  fontSize: 12.sp,
                  height: 1.6,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          actionsPadding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
          actions: [
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 46.h,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(dialogContext, false);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: scheme.onSurface,
                        side: BorderSide(
                          color: scheme.outline.withValues(alpha: 0.45),
                          width: 1,
                        ),
                        backgroundColor: scheme.surfaceContainerHighest
                            .withValues(alpha: 0.35),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13.r),
                        ),
                        elevation: 0,
                        padding: EdgeInsets.zero,
                      ),
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: SizedBox(
                    height: 46.h,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(dialogContext, true);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: scheme.primary,
                        foregroundColor: scheme.onPrimary,
                        elevation: 0,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13.r),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Continue',
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: 5.w),
                          Icon(Icons.arrow_forward_rounded, size: 16.sp),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;

    final success = await MapLauncherHelper.openDirections(
      latitude: place.latitude,
      longitude: place.longitude,
    );

    if (!success && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to open maps. Please try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const DetailsSectionTitle(
          title: 'Where is it?',
          subtitle: 'Discover the location of this destination.',
        ),

        verticalSpace(16),

        LocationMapPreview(
          latitude: place.latitude,
          longitude: place.longitude,
          placeName: place.name,
          onTap: () => _showMapConfirmation(context),
        ),

        verticalSpace(14),

        LocationInfoCard(city: place.city, country: place.country),
      ],
    );
  }
}
