import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourist_app/core/helpers/app_regex.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/core/widgets/app_text_form_field.dart';
import 'package:tourist_app/features/auth/view/signup_view/widgets/password_requirements.dart';
import 'package:tourist_app/features/auth/view/signup_view/widgets/role_selector.dart';
import 'package:tourist_app/features/auth/view_model/signup_cubit/signup_cubit.dart';

class SignupForm extends StatelessWidget {
  const SignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SignupCubit>();

    return Form(
      key: cubit.signupFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // First Name
          _buildLabel(context, 'First name'),
          verticalSpace(8),
          AppTextFormField(
            controller: cubit.firstNameController,
            hintText: 'Enter your first name',
            prefixIcon: Icons.person_outline_rounded,
            textInputAction: TextInputAction.next,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'First name is required';
              }
              return null;
            },
          ),

          verticalSpace(18),

          // Last Name
          _buildLabel(context, 'Last name'),
          verticalSpace(8),
          AppTextFormField(
            controller: cubit.lastNameController,
            hintText: 'Enter your last name',
            prefixIcon: Icons.person_outline_rounded,
            textInputAction: TextInputAction.next,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Last name is required';
              }
              return null;
            },
          ),

          verticalSpace(18),

          // Email
          _buildLabel(context, 'Email address'),
          verticalSpace(8),
          AppTextFormField(
            controller: cubit.signUpEmail,
            hintText: 'Enter your email',
            prefixIcon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: (value) {
              if (value == null ||
                  value.trim().isEmpty ||
                  !AppRegex.isEmailValid(value.trim())) {
                return 'Please enter a valid email';
              }
              return null;
            },
          ),

          verticalSpace(18),

          // Password
          _buildLabel(context, 'Password'),
          verticalSpace(8),
          _PasswordField(
            controller: cubit.signUpPassword,
            hintText: 'Create a password',
            textInputAction: TextInputAction.next,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Password is required';
              }

              if (!AppRegex.hasMinLength(value) ||
                  !AppRegex.hasLowerCase(value) ||
                  !AppRegex.hasUpperCase(value) ||
                  !AppRegex.hasNumber(value) ||
                  !AppRegex.hasSpecialCharacter(value)) {
                return 'Password does not meet the requirements';
              }

              return null;
            },
          ),

          verticalSpace(12),

          PasswordRequirements(passwordController: cubit.signUpPassword),

          verticalSpace(18),

          // Confirm Password
          _buildLabel(context, 'Confirm password'),
          verticalSpace(8),
          _PasswordField(
            controller: cubit.signUpConfirmPassword,
            hintText: 'Confirm your password',
            textInputAction: TextInputAction.done,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please confirm your password';
              }

              if (value != cubit.signUpPassword.text) {
                return 'Passwords do not match';
              }

              return null;
            },
          ),

          verticalSpace(28),

          // Account Type
          Text(
            'Choose your account type',
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),

          verticalSpace(5),

          Text(
            'Select how you want to use Guidexia.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),

          verticalSpace(14),

          const RoleSelector(),
        ],
      ),
    );
  }

  Widget _buildLabel(BuildContext context, String text) {
    return Text(
      text,
      style: Theme.of(
        context,
      ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
    );
  }
}

class _PasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final String? Function(String?) validator;
  final TextInputAction textInputAction;

  const _PasswordField({
    required this.controller,
    required this.hintText,
    required this.validator,
    required this.textInputAction,
  });

  @override
  State<_PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<_PasswordField> {
  bool obscure = true;

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      controller: widget.controller,
      hintText: widget.hintText,
      prefixIcon: Icons.lock_outline_rounded,
      obscureText: obscure,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      suffixIcon: IconButton(
        onPressed: () {
          setState(() => obscure = !obscure);
        },
        icon: Icon(
          obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        ),
      ),
    );
  }
}
