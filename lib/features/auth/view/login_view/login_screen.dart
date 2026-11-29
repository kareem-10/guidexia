import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourist_app/core/functions/auth_navigation.dart';
import 'package:tourist_app/core/functions/show_toast.dart';
import 'package:tourist_app/features/auth/view/login_view/widgets/login_content.dart';
import 'package:tourist_app/features/auth/view_model/login_cubit/login_cubit.dart';
import 'package:tourist_app/features/auth/view_model/login_cubit/login_state.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            showToast('Login successful');
            AuthNavigation.navigateByRole(context, state.user);
          } else if (state is LoginError) {
            showToast(state.message);
          }
        },
        builder: (context, state) {
          return LoginContent(isLoading: state is LoginLoading);
        },
      ),
    );
  }
}
