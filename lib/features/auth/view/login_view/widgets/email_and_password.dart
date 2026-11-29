import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourist_app/core/helpers/app_regex.dart';

import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/core/widgets/app_text_form_field.dart';
import 'package:tourist_app/features/auth/view_model/login_cubit/login_cubit.dart';
import 'password_input_field.dart';

class EmailAndPassword extends StatelessWidget {
  const EmailAndPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LoginCubit>();
    final textTheme = Theme.of(context).textTheme;

    return Form(
      key: cubit.signInFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Email address',
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          verticalSpace(10),
          AppTextFormField(
            controller: cubit.signInEmail,
            hintText: 'Enter your email',
            prefixIcon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your email';
              }

              if (!AppRegex.isEmailValid(value.trim())) {
                return 'Please enter a valid email';
              }

              return null;
            },
          ),
          verticalSpace(22),
          Text(
            'Password',
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          verticalSpace(10),
          PasswordInputField(
            controller: cubit.signInPassword,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your password';
              }

              return null;
            },
          ),
        ],
      ),
    );
  }
}
