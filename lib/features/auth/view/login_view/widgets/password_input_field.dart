import 'package:flutter/material.dart';
import 'package:tourist_app/core/widgets/app_text_form_field.dart';

class PasswordInputField extends StatefulWidget {
  final TextEditingController controller;
  final String? Function(String?) validator;

  const PasswordInputField({
    super.key,
    required this.controller,
    required this.validator,
  });

  @override
  State<PasswordInputField> createState() => _PasswordInputFieldState();
}

class _PasswordInputFieldState extends State<PasswordInputField> {
  bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return AppTextFormField(
      controller: widget.controller,
      hintText: 'Enter your password',
      prefixIcon: Icons.lock_outline_rounded,
      validator: widget.validator,
      obscureText: _isObscure,
      suffixIcon: IconButton(
        onPressed: () {
          setState(() {
            _isObscure = !_isObscure;
          });
        },
        icon: Icon(
          _isObscure
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          color: colors.onSurfaceVariant,
          size: 20,
        ),
      ),
    );
  }
}
