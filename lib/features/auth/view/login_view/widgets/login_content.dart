import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/core/widgets/app_text_button.dart';
import 'package:tourist_app/features/auth/view/login_view/widgets/email_and_password.dart';
import 'package:tourist_app/features/auth/view/login_view/widgets/login_footer.dart';
import 'package:tourist_app/features/auth/view/login_view/widgets/login_header.dart';
import 'package:tourist_app/features/auth/view_model/login_cubit/login_cubit.dart';

class LoginContent extends StatelessWidget {
  final bool isLoading;

  const LoginContent({super.key, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.fromLTRB(22.w, 18.h, 22.w, 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const LoginHeader(),

            verticalSpace(30),

            const EmailAndPassword(),

            verticalSpace(28),

            AppTextButton(
              buttonText: 'Login',
              isLoading: isLoading,
              showArrow: true,
              onPressed: () => _validateAndLogin(context),
            ),

            verticalSpace(24),

            const LoginFooter(),
          ],
        ),
      ),
    );
  }

  void _validateAndLogin(BuildContext context) {
    final cubit = context.read<LoginCubit>();

    if (cubit.signInFormKey.currentState?.validate() ?? false) {
      cubit.signIn();
    }
  }
}
