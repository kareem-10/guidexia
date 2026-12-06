import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/features/profile/view/widgets/confirm_logout.dart';
import 'package:tourist_app/features/profile/view/widgets/profile_header.dart';
import 'package:tourist_app/features/profile/view/widgets/profile_menu_data.dart';
import 'package:tourist_app/features/profile/view/widgets/profile_menu_section.dart';
import 'package:tourist_app/features/profile/view/widgets/profile_section_title.dart';
import 'package:tourist_app/features/profile/view/widgets/show_edit_profile.dart';
import 'package:tourist_app/features/profile/view/widgets/show_notifications.dart';
import 'package:tourist_app/features/profile/view/widgets/show_personal_info.dart';
import 'package:tourist_app/features/profile/view/widgets/show_settings.dart';
import 'package:tourist_app/features/profile/view/widgets/my_trips/show_trip.dart';
import 'package:tourist_app/features/profile/view_model/cubit/profile_cubit.dart';
import 'package:tourist_app/features/profile/view_model/cubit/profile_state.dart';

class ProfileContent extends StatelessWidget {
  final ProfileState state;

  const ProfileContent({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final profile = state.profile!;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        ProfileHeader(
          profile: profile,
          onEdit: () => showEditProfile(context, profile),
          onChangePhoto: () {
            context.read<ProfileCubit>().pickProfileImage();
          },
        ),

        const ProfileSectionTitle(
          title: 'Your account',
          subtitle: 'Manage your personal space',
        ),

        ProfileMenuSection(
          items: [
            ProfileMenuData(
              icon: Icons.person_outline_rounded,
              title: 'Personal information',
              subtitle: 'Your details and contact information',
              onTap: () => showPersonalInfo(context, profile),
            ),
            ProfileMenuData(
              icon: Icons.map_outlined,
              title: 'My trips',
              subtitle: 'Your upcoming and past adventures',
              onTap: () async {
                final cubit = context.read<ProfileCubit>();

                await cubit.refreshTrips();

                if (!context.mounted) return;

                final updatedState = cubit.state;

                showTrips(
                  context,
                  upcomingTrips: updatedState.upcomingTrips,
                  pastTrips: updatedState.pastTrips,
                );
              },
            ),
            ProfileMenuData(
              icon: Icons.notifications_none_rounded,
              title: 'Notifications',
              subtitle: 'Manage your notification preferences',
              onTap: () => showNotifications(context, state),
            ),
            ProfileMenuData(
              icon: Icons.settings_outlined,
              title: 'Settings',
              subtitle: 'Appearance and app preferences',
              onTap: () => showSettings(context, state),
            ),
          ],
        ),

        verticalSpace(22),

        ProfileMenuSection(
          items: [
            ProfileMenuData(
              icon: Icons.logout_rounded,
              title: 'Log out',
              subtitle: 'Sign out from your account',
              destructive: true,
              onTap: () => confirmLogout(context),
            ),
          ],
        ),
      ],
    );
  }
}
