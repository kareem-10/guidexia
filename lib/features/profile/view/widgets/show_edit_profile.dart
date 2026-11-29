import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/functions/show_toast.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/features/profile/data/models/profile_model.dart';
import 'package:tourist_app/features/profile/view_model/cubit/profile_cubit.dart';
import 'package:tourist_app/features/profile/view_model/cubit/profile_state.dart';
import 'profile_edit_field.dart';

Future<void> showEditProfile(BuildContext context, ProfileModel profile) async {
  final cubit = context.read<ProfileCubit>();

  await showDialog<void>(
    context: context,
    builder: (_) => BlocProvider.value(
      value: cubit,
      child: EditProfileDialog(profile: profile),
    ),
  );
}

class EditProfileDialog extends StatefulWidget {
  final ProfileModel profile;

  const EditProfileDialog({super.key, required this.profile});

  @override
  State<EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<EditProfileDialog> {
  late final TextEditingController firstName;
  late final TextEditingController lastName;
  late final TextEditingController email;
  late final TextEditingController phone;
  late final TextEditingController location;
  late final TextEditingController bio;

  @override
  void initState() {
    super.initState();
    firstName = TextEditingController(text: widget.profile.firstName);
    lastName = TextEditingController(text: widget.profile.lastName);
    email = TextEditingController(text: widget.profile.email);
    phone = TextEditingController(text: widget.profile.phone);
    location = TextEditingController(text: widget.profile.location);
    bio = TextEditingController(text: widget.profile.bio);
  }

  @override
  void dispose() {
    firstName.dispose();
    lastName.dispose();
    email.dispose();
    phone.dispose();
    location.dispose();
    bio.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    final success = await context.read<ProfileCubit>().updateProfile(
      firstName: firstName.text.trim(),
      lastName: lastName.text.trim(),
      phoneNumber: phone.text.trim(),
      location: location.text.trim(),
      bio: bio.text.trim(),
    );

    if (!mounted) return;

    if (success) {
      Navigator.pop(context);
      showToast('Profile updated successfully');
    } else {
      showToast('Could not update profile');
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final isLoading = state.status == ProfileStatus.loading;

        return Dialog(
          backgroundColor: scheme.surface,
          insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: 0.82.sh),
            child: Padding(
              padding: EdgeInsets.fromLTRB(20.w, 22.h, 20.w, 18.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 43.w,
                        height: 43.w,
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        child: Icon(
                          Icons.edit_outlined,
                          color: scheme.primary,
                          size: 21.sp,
                        ),
                      ),
                      horizontalSpace(12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Edit profile',
                              style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: FontWeight.w800,
                                color: scheme.onSurface,
                              ),
                            ),
                            verticalSpace(3),
                            Text(
                              'Keep your information up to date',
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: isLoading
                            ? null
                            : () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),

                  verticalSpace(22),

                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          ProfileEditField(
                            controller: firstName,
                            label: 'First name',
                            icon: Icons.person_outline_rounded,
                          ),
                          ProfileEditField(
                            controller: lastName,
                            label: 'Last name',
                            icon: Icons.person_outline_rounded,
                          ),
                          ProfileEditField(
                            controller: email,
                            label: 'Email address',
                            icon: Icons.email_outlined,
                            readOnly: true,
                          ),
                          ProfileEditField(
                            controller: phone,
                            label: 'Phone number',
                            icon: Icons.phone_outlined,
                          ),
                          ProfileEditField(
                            controller: location,
                            label: 'Location',
                            icon: Icons.location_on_outlined,
                          ),
                          ProfileEditField(
                            controller: bio,
                            label: 'About you',
                            icon: Icons.notes_rounded,
                            maxLines: 3,
                          ),
                        ],
                      ),
                    ),
                  ),

                  verticalSpace(22),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: isLoading
                              ? null
                              : () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            minimumSize: Size.fromHeight(46.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(13.r),
                            ),
                          ),
                          child: const Text('Cancel'),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: FilledButton(
                          onPressed: isLoading ? null : _saveProfile,
                          style: FilledButton.styleFrom(
                            minimumSize: Size.fromHeight(46.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(13.r),
                            ),
                          ),
                          child: isLoading
                              ? SizedBox(
                                  width: 19.w,
                                  height: 19.w,
                                  child: Image.asset(
                                    'assets/images/loading.gif',
                                  ),
                                )
                              : const Text('Save changes'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
