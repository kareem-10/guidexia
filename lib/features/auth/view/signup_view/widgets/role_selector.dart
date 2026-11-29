import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/features/auth/view/signup_view/widgets/role_card.dart';
import 'package:tourist_app/features/auth/view_model/signup_cubit/signup_cubit.dart';
import 'package:tourist_app/features/auth/view_model/signup_cubit/signup_state.dart';

class RoleSelector extends StatelessWidget {
  const RoleSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SignupCubit>();

    return BlocBuilder<SignupCubit, SignupState>(
      builder: (context, state) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: RoleCard(
                title: 'Tourist',
                subtitle: 'Discover places and plan your next trip.',
                icon: Icons.explore_rounded,
                selected: cubit.selectedRole == 'Tourist',
                onTap: () => cubit.selectRole('Tourist'),
              ),
            ),

            SizedBox(width: 12.w),

            Expanded(
              child: RoleCard(
                title: 'Tour Guide',
                subtitle: 'Share your experience with travelers.',
                icon: Icons.tour_rounded,
                selected: cubit.selectedRole == 'TourGuide',
                onTap: () => cubit.selectRole('TourGuide'),
              ),
            ),
          ],
        );
      },
    );
  }
}
