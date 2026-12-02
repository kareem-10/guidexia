import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/features/explore/view_model/cubit/explore_cubit.dart';
import 'package:tourist_app/features/explore/view_model/cubit/explore_state.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  static const categories = [
    {'name': 'All', 'api': 'All'},
    {'name': 'Beaches', 'api': 'Beaches'},
    {'name': 'Culture', 'api': 'Cultural'},
    {'name': 'Coastal escape', 'api': 'CoastalEscape'},
    {'name': 'Island', 'api': 'Island'},
    {'name': 'History', 'api': 'Historic'},
    {'name': 'Nature', 'api': 'Nature'},
    {'name': 'Leisure', 'api': 'Leisure'},
    {'name': 'Religious', 'api': 'Religious'},
  ];

  static const Map<String, IconData> categoryIcons = {
    'All': Icons.explore_rounded,
    'Beaches': Icons.beach_access_rounded,
    'Culture': Icons.museum_rounded,
    'Coastal escape': Icons.waves_rounded,
    'Island': Icons.sailing_rounded,
    'History': Icons.account_balance_rounded,
    'Nature': Icons.park_rounded,
    'Leisure': Icons.attractions_rounded,
    'Religious': Icons.mosque_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 48.h,
      child: BlocBuilder<ExploreCubit, ExploreState>(
        builder: (context, state) {
          final cubit = context.read<ExploreCubit>();

          return ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 1.w),
            itemCount: categories.length,
            separatorBuilder: (_, _) => SizedBox(width: 10.w),
            itemBuilder: (context, index) {
              final category = categories[index];
              final name = category['name']!;
              final api = category['api']!;
              final selected = cubit.selectedCategory == api;

              return _CategoryItem(
                key: ValueKey(api),
                name: name,
                icon: categoryIcons[name]!,
                selected: selected,
                onTap: () => cubit.selectCategory(api),
              );
            },
          );
        },
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final String name;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryItem({
    super.key,
    required this.name,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return AnimatedScale(
      scale: selected ? 1 : 0.97,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutBack,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(30.r),
          splashColor: scheme.onPrimary.withValues(alpha: 0.12),
          highlightColor: scheme.onPrimary.withValues(alpha: 0.06),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeOutCubic,
            padding: EdgeInsets.symmetric(
              horizontal: selected ? 17.w : 15.w,
              vertical: 9.h,
            ),
            decoration: BoxDecoration(
              gradient: selected
                  ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        scheme.primary,
                        Color.lerp(scheme.primary, scheme.tertiary, 0.32)!,
                      ],
                    )
                  : null,
              color: selected ? null : scheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(30.r),
              border: Border.all(
                color: selected
                    ? scheme.primary.withValues(alpha: 0.2)
                    : scheme.outlineVariant.withValues(alpha: 0.45),
                width: 1,
              ),
              boxShadow: selected
                  ? [
                      BoxShadow(
                        color: scheme.primary.withValues(alpha: 0.22),
                        blurRadius: 13.r,
                        offset: Offset(0, 5.h),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: 27.w,
                  height: 27.w,
                  decoration: BoxDecoration(
                    color: selected
                        ? scheme.onPrimary.withValues(alpha: 0.16)
                        : scheme.primary.withValues(alpha: 0.09),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 15.sp,
                    color: selected ? scheme.onPrimary : scheme.primary,
                  ),
                ),
                SizedBox(width: 8.w),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOut,
                  style: TextStyle(
                    color: selected ? scheme.onPrimary : scheme.onSurface,
                    fontSize: 11.5.sp,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                    letterSpacing: 0.1,
                  ),
                  child: Text(name),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  child: selected
                      ? Row(
                          children: [
                            SizedBox(width: 7.w),
                            Icon(
                              Icons.check_circle_rounded,
                              size: 14.sp,
                              color: scheme.onPrimary.withValues(alpha: 0.95),
                            ),
                          ],
                        )
                      : const SizedBox(width: 0),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
