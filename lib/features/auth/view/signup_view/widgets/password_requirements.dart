import 'package:flutter/material.dart';
import 'package:tourist_app/core/helpers/app_regex.dart';
import 'package:tourist_app/core/helpers/spacing.dart';

class PasswordRequirements extends StatefulWidget {
  final TextEditingController passwordController;

  const PasswordRequirements({super.key, required this.passwordController});

  @override
  State<PasswordRequirements> createState() => _PasswordRequirementsState();
}

class _PasswordRequirementsState extends State<PasswordRequirements> {
  @override
  void initState() {
    super.initState();
    widget.passwordController.addListener(_onPasswordChanged);
  }

  void _onPasswordChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.passwordController.removeListener(_onPasswordChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final password = widget.passwordController.text;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _requirement('8 characters minimum', AppRegex.hasMinLength(password)),
        _requirement('One uppercase letter', AppRegex.hasUpperCase(password)),
        _requirement('One lowercase letter', AppRegex.hasLowerCase(password)),
        _requirement('One number', AppRegex.hasNumber(password)),
        _requirement(
          'One special character',
          AppRegex.hasSpecialCharacter(password),
        ),
      ],
    );
  }

  Widget _requirement(String text, bool valid) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(
            valid ? Icons.check_circle : Icons.circle_outlined,
            size: 15,
            color: valid ? scheme.primary : scheme.onSurfaceVariant,
          ),
          horizontalSpace(8),
          Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: valid ? scheme.primary : scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
