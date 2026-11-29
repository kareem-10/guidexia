import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/functions/auth_navigation.dart';
import 'package:tourist_app/core/functions/show_toast.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/core/widgets/app_text_button.dart';
import 'package:tourist_app/features/auth/view/signup_view/widgets/already_have_account_text.dart';
import 'package:tourist_app/features/auth/view/signup_view/widgets/signup_form.dart';
import 'package:tourist_app/features/auth/view/signup_view/widgets/signup_header.dart';
import 'package:tourist_app/features/auth/view_model/signup_cubit/signup_cubit.dart';
import 'package:tourist_app/features/auth/view_model/signup_cubit/signup_state.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocConsumer<SignupCubit, SignupState>(
      listener: (context, state) {
        if (state is SignupSuccess) {
          showToast('Account created successfully');
          AuthNavigation.navigateByRole(context, state.user);
        } else if (state is SignupError) {
          showToast(state.message);
        }
      },
      builder: (context, state) {
        final isLoading = state is SignupLoading;

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(22.w, 18.h, 22.w, 28.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SignupHeader(),

                  verticalSpace(28),

                  Text(
                    'Create your account',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.6,
                    ),
                  ),

                  verticalSpace(7),

                  Text(
                    'Tell us a little about yourself to get started.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),

                  verticalSpace(25),

                  const SignupForm(),

                  verticalSpace(28),

                  AppTextButton(
                    buttonText: 'Create Account',
                    isLoading: isLoading,
                    showArrow: true,
                    onPressed: isLoading
                        ? null
                        : () => _validateAndSignup(context),
                  ),

                  verticalSpace(23),

                  Center(child: const AlreadyHaveAccountText()),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _validateAndSignup(BuildContext context) {
    final cubit = context.read<SignupCubit>();

    if (cubit.signupFormKey.currentState?.validate() ?? false) {
      cubit.signUp();
    }
  }
}
