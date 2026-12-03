import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/helpers/image_url_helper.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/features/profile/data/models/profile_model.dart';

class ProfileHeader extends StatelessWidget {
  final ProfileModel profile;
  final VoidCallback onEdit;
  final VoidCallback onChangePhoto;

  const ProfileHeader({
    super.key,
    required this.profile,
    required this.onEdit,
    required this.onChangePhoto,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.65),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: onChangePhoto,
                child: Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: scheme.primary.withValues(alpha: 0.35),
                          width: 1.5,
                        ),
                      ),
                      child: CircleAvatar(
                        radius: 37.r,
                        backgroundColor: scheme.surfaceContainerHighest,
                        backgroundImage:
                            profile.imageUrl != null &&
                                profile.imageUrl!.isNotEmpty
                            ? CachedNetworkImageProvider(
                                ImageUrlHelper.fixUrl(profile.imageUrl) ?? '',
                              )
                            : null,
                        child: (profile.imageUrl?.isNotEmpty ?? false)
                            ? null
                            : Icon(
                                Icons.person_rounded,
                                size: 38.sp,
                                color: scheme.primary,
                              ),
                      ),
                    ),
                    Positioned(
                      bottom: 2.h,
                      right: 1.w,
                      child: Container(
                        padding: EdgeInsets.all(6.w),
                        decoration: BoxDecoration(
                          color: scheme.primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: scheme.surface, width: 2),
                        ),
                        child: Icon(
                          Icons.camera_alt_rounded,
                          size: 12.sp,
                          color: scheme.onPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              horizontalSpace(15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w800,
                        color: scheme.onSurface,
                      ),
                    ),
                    verticalSpace(7),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 5.h,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        profile.role.toUpperCase(),
                        style: TextStyle(
                          color: scheme.primary,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    verticalSpace(7),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 14.sp,
                          color: scheme.onSurfaceVariant,
                        ),
                        horizontalSpace(3),
                        Expanded(
                          child: Text(
                            profile.location?.isNotEmpty == true
                                ? profile.location!
                                : 'Location not added',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: scheme.onSurfaceVariant,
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

          verticalSpace(18),

          SizedBox(
            width: double.infinity,
            height: 44.h,
            child: OutlinedButton.icon(
              onPressed: onEdit,
              icon: const Icon(Icons.edit_outlined, size: 17),
              label: const Text('Edit profile'),
              style: OutlinedButton.styleFrom(
                foregroundColor: scheme.primary,
                side: BorderSide(color: scheme.primary.withValues(alpha: 0.35)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13.r),
                ),
                textStyle: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
