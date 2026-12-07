import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tourist_app/features/saved/view_model/cubit/saved_cubit.dart';
import 'package:tourist_app/features/saved/view_model/cubit/saved_state.dart';

class FavoriteIconButton extends StatelessWidget {
  final int entityId;
  final String entityType;
  final bool overlay;
  final double? iconSize;

  const FavoriteIconButton({
    super.key,
    required this.entityId,
    required this.entityType,
    this.overlay = true,
    this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return BlocBuilder<SavedCubit, SavedState>(
      builder: (context, state) {
        final cubit = context.read<SavedCubit>();

        final isSaved =
            state is SavedSuccess &&
            state.saves.any(
              (save) =>
                  save.entityType.toLowerCase() == entityType.toLowerCase() &&
                  save.entityId == entityId,
            );

        final toggleKey = '${entityType.toLowerCase()}_$entityId';
        final isToggling = cubit.togglingItems.contains(toggleKey);

        final iconColor = isSaved
            ? scheme.primary
            : overlay
            ? Colors.white
            : scheme.primary.withValues(alpha: 0.4);

        final button = Container(
          width: 36.w,
          height: 36.w,
          decoration: BoxDecoration(
            color: overlay
                ? Colors.white.withValues(alpha: 0.14)
                : Colors.transparent,
            shape: BoxShape.circle,
            border: overlay
                ? Border.all(
                    color: Colors.white.withValues(alpha: 0.24),
                    width: 0.8,
                  )
                : null,
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            splashRadius: 20.r,
            tooltip: isSaved ? 'Remove from saved' : 'Save',
            onPressed: isToggling || state is! SavedSuccess
                ? null
                : () => cubit.toggleSave(
                    entityType: entityType,
                    entityId: entityId,
                  ),
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              reverseDuration: const Duration(milliseconds: 180),
              switchInCurve: Curves.elasticOut,
              switchOutCurve: Curves.easeIn,
              transitionBuilder: (child, animation) {
                return ScaleTransition(scale: animation, child: child);
              },
              child: Icon(
                isSaved
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                key: ValueKey(isSaved),
                color: iconColor,
                size: (iconSize ?? 19).sp,
              ),
            ),
          ),
        );

        final favoriteButton = GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {},
          child: button,
        );

        if (!overlay) return favoriteButton;

        return ClipOval(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: favoriteButton,
          ),
        );
      },
    );
  }
}
