import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/features/profile/data/models/profile_model.dart';
import 'package:tourist_app/features/profile/view/widgets/show_edit_profile.dart';
import 'profile_info_row.dart';

void showPersonalInfo(BuildContext context, ProfileModel profile) {
  final scheme = Theme.of(context).colorScheme;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: scheme.surface,
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(22.w, 8.h, 22.w, 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Personal information',
                style: TextStyle(
                  fontSize: 19.sp,
                  fontWeight: FontWeight.w800,
                  color: scheme.onSurface,
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                'Your personal details and contact information',
                style: TextStyle(
                  fontSize: 11.sp,
                  color: scheme.onSurfaceVariant,
                ),
              ),
              SizedBox(height: 16.h),

              ProfileInfoRow(
                label: 'Full name',
                value: profile.name,
                icon: Icons.person_outline_rounded,
              ),
              Divider(
                height: 1,
                color: scheme.outlineVariant.withValues(alpha: 0.6),
              ),
              ProfileInfoRow(
                label: 'Email address',
                value: profile.email,
                icon: Icons.email_outlined,
              ),
              Divider(
                height: 1,
                color: scheme.outlineVariant.withValues(alpha: 0.6),
              ),
              ProfileInfoRow(
                label: 'Phone number',
                value: profile.phone,
                icon: Icons.phone_outlined,
              ),
              Divider(
                height: 1,
                color: scheme.outlineVariant.withValues(alpha: 0.6),
              ),
              ProfileInfoRow(
                label: 'Location',
                value: profile.location ?? '',
                icon: Icons.location_on_outlined,
              ),

              SizedBox(height: 20.h),

              SizedBox(
                width: double.infinity,
                height: 48.h,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.pop(sheetContext);
                    showEditProfile(context, profile);
                  },
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: const Text('Edit information'),
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
