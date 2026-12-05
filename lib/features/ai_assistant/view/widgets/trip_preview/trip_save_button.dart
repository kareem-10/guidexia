import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TripSaveButton extends StatelessWidget {
  final bool isSaving;
  final bool isSaved;
  final VoidCallback onPressed;

  const TripSaveButton({
    super.key,
    required this.isSaving,
    required this.isSaved,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      height: 54.h,
      child: ElevatedButton(
        onPressed: isSaving || isSaved ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          disabledBackgroundColor: isSaved
              ? colors.primaryContainer
              : colors.surfaceContainerHighest,
          disabledForegroundColor: isSaved
              ? colors.onPrimaryContainer
              : colors.onSurfaceVariant,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
        child: isSaving
            ? SizedBox(
                width: 22.w,
                height: 22.w,
                child: CircularProgressIndicator(
                  strokeWidth: 2.3,
                  color: colors.onPrimary,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    isSaved
                        ? Icons.check_circle_rounded
                        : Icons.bookmark_add_rounded,
                    size: 19.sp,
                  ),
                  SizedBox(width: 9.w),
                  Text(
                    isSaved ? 'Trip Saved' : 'Save this trip',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
