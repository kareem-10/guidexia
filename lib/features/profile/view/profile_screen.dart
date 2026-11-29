import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourist_app/core/widgets/app_bar_title.dart';
import '../view_model/cubit/profile_cubit.dart';
import '../view_model/cubit/profile_state.dart';
import 'widgets/profile_content.dart';
import 'widgets/profile_error.dart';
import 'widgets/profile_loading.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().loadProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const AppBarTitle(text: 'Profile'),
      ),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          if (state.status == ProfileStatus.loading ||
              state.status == ProfileStatus.initial) {
            return const ProfileLoading();
          }

          if (state.status == ProfileStatus.failure || state.profile == null) {
            return const ProfileError();
          }

          return ProfileContent(state: state);
        },
      ),
    );
  }
}
