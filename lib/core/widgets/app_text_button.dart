import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback? onPressed;

  final bool isLoading;
  final bool showArrow;

  final double? borderRadius;
  final double? buttonWidth;
  final double? buttonHeight;
  final double? horizontalPadding;
  final double? verticalPadding;

  final Color? backgroundColor;
  final List<Color>? gradientColors;
  final Color? shadowColor;

  final TextStyle? textStyle;
  final Widget? loadingWidget;

  const AppTextButton({
    super.key,
    required this.buttonText,
    required this.onPressed,
    this.isLoading = false,
    this.showArrow = false,
    this.borderRadius,
    this.buttonWidth,
    this.buttonHeight,
    this.horizontalPadding,
    this.verticalPadding,
    this.backgroundColor,
    this.gradientColors,
    this.shadowColor,
    this.textStyle,
    this.loadingWidget,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final radius = borderRadius?.r ?? 17.r;

    final gradient =
        gradientColors ??
        [colors.primary, Color.lerp(colors.primary, colors.tertiary, 0.45)!];

    return Container(
      width: buttonWidth?.w ?? double.infinity,
      height: buttonHeight?.h ?? 57.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: backgroundColor == null
            ? LinearGradient(
                colors: gradient,
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              )
            : null,
        color: backgroundColor,
        boxShadow: shadowColor == null
            ? [
                BoxShadow(
                  color: colors.primary.withValues(alpha: 0.20),
                  blurRadius: 16,
                  offset: const Offset(0, 7),
                ),
              ]
            : [
                BoxShadow(
                  color: shadowColor!,
                  blurRadius: 16,
                  offset: const Offset(0, 7),
                ),
              ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(radius),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding?.w ?? 12.w,
              vertical: verticalPadding?.h ?? 10.h,
            ),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: isLoading
                    ? loadingWidget ??
                          SizedBox(
                            key: const ValueKey('loading'),
                            width: 23.w,
                            height: 23.w,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.3,
                              color: colors.onPrimary,
                            ),
                          )
                    : Row(
                        key: const ValueKey('content'),
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            buttonText,
                            style:
                                textStyle ??
                                Theme.of(
                                  context,
                                ).textTheme.titleSmall?.copyWith(
                                  color: colors.onPrimary,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          if (showArrow) ...[
                            SizedBox(width: 10.w),
                            Icon(
                              Icons.arrow_forward_rounded,
                              color: colors.onPrimary,
                              size: 20.sp,
                            ),
                          ],
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
