import 'dart:ui'; // مهم جداً لاستيراد ImageFilter
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:tourist_app/core/di/dependancy_injection.dart';
import 'package:tourist_app/features/explore/view/explore_screen.dart';
import 'package:tourist_app/features/explore/view_model/cubit/explore_cubit.dart';
import 'package:tourist_app/features/guides/view/screens/guides_screen.dart';
import 'package:tourist_app/features/guides/view_model/guide_cubit/guides_cubit.dart';
import 'package:tourist_app/features/profile/view/profile_screen.dart';
import 'package:tourist_app/features/profile/view_model/cubit/profile_cubit.dart';
import 'package:tourist_app/features/saved/view/saved_screen.dart';
import 'package:tourist_app/features/saved/view_model/cubit/saved_cubit.dart';
import 'package:tourist_app/features/stays/view/stays_screen.dart';
import 'package:tourist_app/features/stays/view_model/cubit/stay_cubit.dart';

class NavBarWidget extends StatelessWidget {
  const NavBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocProvider(
      create: (context) => getIt<SavedCubit>()..getSaves(),
      child: PersistentTabView(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        resizeToAvoidBottomInset: false,
        navBarOverlap: const NavBarOverlap.full(),
        tabs: [
          PersistentTabConfig(
            screen: BlocProvider(
              create: (context) => getIt<ExploreCubit>(),
              child: const ExploreScreen(),
            ),
            item: ItemConfig(
              icon: const Icon(Icons.explore_outlined),
              activeForegroundColor: primary,
              activeColorSecondary: primary,
              inactiveBackgroundColor: isDark
                  ? Colors.grey.shade500
                  : Colors.black45,
              inactiveForegroundColor: isDark
                  ? Colors.grey.shade500
                  : Colors.black45,
              title: "Explore",
            ),
          ),
          PersistentTabConfig(
            screen: BlocProvider(
              create: (context) => getIt<GuidesCubit>()..loadGuides(),
              child: const GuidesScreen(),
            ),
            item: ItemConfig(
              icon: const Icon(Icons.group_outlined),
              activeForegroundColor: primary,
              activeColorSecondary: primary,
              inactiveBackgroundColor: isDark
                  ? Colors.grey.shade500
                  : Colors.black45,
              inactiveForegroundColor: isDark
                  ? Colors.grey.shade500
                  : Colors.black45,
              title: "Guides",
            ),
          ),
          PersistentTabConfig(
            screen: BlocProvider(
              create: (context) => getIt<StayCubit>()..getStays(),
              child: const StaysScreen(),
            ),
            item: ItemConfig(
              icon: const Icon(Icons.hotel_outlined),
              activeForegroundColor: primary,
              activeColorSecondary: primary,
              inactiveBackgroundColor: isDark
                  ? Colors.grey.shade500
                  : Colors.black45,
              inactiveForegroundColor: isDark
                  ? Colors.grey.shade500
                  : Colors.black45,
              title: "Stays",
            ),
          ),
          PersistentTabConfig(
            screen: const SavedScreen(),
            item: ItemConfig(
              icon: const Icon(Icons.favorite_border_outlined),
              activeForegroundColor: primary,
              activeColorSecondary: primary,
              inactiveBackgroundColor: isDark
                  ? Colors.grey.shade500
                  : Colors.black45,
              inactiveForegroundColor: isDark
                  ? Colors.grey.shade500
                  : Colors.black45,
              title: "Saved",
            ),
          ),
          PersistentTabConfig(
            screen: BlocProvider(
              create: (context) => getIt<ProfileCubit>(),
              child: const ProfileScreen(),
            ),
            item: ItemConfig(
              icon: const Icon(Icons.person_outlined),
              activeForegroundColor: primary,
              activeColorSecondary: primary,
              inactiveBackgroundColor: isDark
                  ? Colors.grey.shade500
                  : Colors.black45,
              inactiveForegroundColor: isDark
                  ? Colors.grey.shade500
                  : Colors.black45,
              title: "Profile",
            ),
          ),
        ],

        navBarBuilder: (navBarConfig) => Padding(
          padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 18.h),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30.r),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF172727).withValues(alpha: 0.3)
                      : Colors.white.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(30.r),
                  border: Border.all(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.12)
                        : Colors.white.withValues(alpha: 0.5),
                    width: 1.1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: isDark ? 0.22 : 0.09,
                      ),
                      blurRadius: 28.r,
                      spreadRadius: 1,
                      offset: Offset(0, 9.h),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // Subtle glass highlight
                    Positioned(
                      top: 0,
                      left: 25.w,
                      right: 25.w,
                      child: Container(
                        height: 1,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Colors.white.withValues(alpha: 0.65),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),

                    Style6BottomNavBar(
                      navBarConfig: navBarConfig,
                      navBarDecoration: const NavBarDecoration(
                        color: Colors.transparent,
                      ),
                    ),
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
