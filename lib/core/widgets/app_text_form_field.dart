import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final String? labelText;

  final IconData? prefixIcon;
  final Widget? suffixIcon;

  final String? Function(String?)? validator;

  final TextInputType keyboardType;
  final TextInputAction? textInputAction;

  final bool obscureText;
  final bool readOnly;
  final bool enabled;
  final int maxLines;
  final int? maxLength;

  final EdgeInsetsGeometry? contentPadding;
  final Color? backgroundColor;
  final Color? prefixIconColor;

  final TextStyle? inputTextStyle;
  final TextStyle? hintStyle;

  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;

  final void Function(String)? onChanged;
  final void Function()? onTap;
  final void Function(String)? onFieldSubmitted;

  const AppTextFormField({
    super.key,
    this.controller,
    required this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.textInputAction,
    this.obscureText = false,
    this.readOnly = false,
    this.enabled = true,
    this.maxLines = 1,
    this.maxLength,
    this.contentPadding,
    this.backgroundColor,
    this.prefixIconColor,
    this.inputTextStyle,
    this.hintStyle,
    this.enabledBorder,
    this.focusedBorder,
    this.onChanged,
    this.onTap,
    this.onFieldSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final defaultBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.r),
      borderSide: BorderSide(color: colors.outline.withValues(alpha: 0.15)),
    );

    final activeBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.r),
      borderSide: BorderSide(color: colors.primary, width: 1.5),
    );

    final errorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.r),
      borderSide: BorderSide(color: colors.error),
    );

    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      obscureText: obscureText,
      readOnly: readOnly,
      enabled: enabled,
      maxLines: obscureText ? 1 : maxLines,
      maxLength: maxLength,
      onChanged: onChanged,
      onTap: onTap,
      onFieldSubmitted: onFieldSubmitted,
      style:
          inputTextStyle ??
          textTheme.bodyMedium?.copyWith(
            fontSize: 14.sp,
            color: colors.onSurface,
            fontWeight: FontWeight.w500,
          ),
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,

        hintStyle:
            hintStyle ??
            textTheme.bodyMedium?.copyWith(
              fontSize: 13.sp,
              color: colors.onSurfaceVariant.withValues(alpha: 0.7),
            ),

        prefixIcon: prefixIcon == null
            ? null
            : Icon(
                prefixIcon,
                size: 20.sp,
                color: prefixIconColor ?? colors.onSurfaceVariant,
              ),

        suffixIcon: suffixIcon,

        filled: true,
        fillColor:
            backgroundColor ??
            colors.surfaceContainerHighest.withValues(alpha: 0.35),

        isDense: true,

        contentPadding:
            contentPadding ??
            EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),

        border: defaultBorder,
        enabledBorder: enabledBorder ?? defaultBorder,
        focusedBorder: focusedBorder ?? activeBorder,
        errorBorder: errorBorder,
        focusedErrorBorder: errorBorder,
        disabledBorder: defaultBorder,
      ),
    );
  }
}
