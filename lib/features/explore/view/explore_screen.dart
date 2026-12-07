import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tourist_app/core/di/dependancy_injection.dart';
import 'package:tourist_app/core/widgets/search_bar_widget.dart';

import 'package:tourist_app/features/ai_assistant/view/screens/ai_chat_screen.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/ai_assistant_entry_card.dart';
import 'package:tourist_app/features/ai_assistant/view_model/cubit/ai_cubit.dart';

import 'package:tourist_app/features/explore/view/widgets/category_list.dart';
import 'package:tourist_app/features/explore/view/widgets/explore_header.dart';
import 'package:tourist_app/features/explore/view/widgets/explore_shimmer.dart';
import 'package:tourist_app/features/explore/view/widgets/places_grid.dart';
import 'package:tourist_app/features/explore/view_model/cubit/explore_cubit.dart';
import 'package:tourist_app/features/explore/view_model/cubit/explore_state.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<ExploreCubit>().getPlaces();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _openAiAssistant() {
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => getIt<AiCubit>(),
          child: const AiChatScreen(),
        ),
      ),
    );
  }

  Widget _buildPlacesContent() {
    return BlocBuilder<ExploreCubit, ExploreState>(
      builder: (context, state) {
        if (state is ExploreLoading) {
          return const SliverToBoxAdapter(child: ExploreShimmer());
        }

        if (state is ExploreFailure) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: _ExploreError(
              message: state.message,
              onRetry: () {
                context.read<ExploreCubit>().getPlaces();
              },
            ),
          );
        }

        if (state is ExploreSuccess) {
          return PlacesGrid(
            pagingState: state.pagingState,
            fetchNextPage: context.read<ExploreCubit>().fetchNextPage,
          );
        }

        return const SliverToBoxAdapter(child: SizedBox.shrink());
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 5.h),

              const ExploreHeader(),

              SizedBox(height: 20.h),

              SearchBarWidget(
                controller: searchController,
                hintText: 'Where do you want to explore?',
                onChanged: (value) {
                  context.read<ExploreCubit>().searchPlaces(value);
                },
              ),

              SizedBox(height: 19.h),

              const CategoryList(),

              SizedBox(height: 19.h),

              Expanded(
                child: CustomScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 15.h),
                        child: AiAssistantEntryCard(onTap: _openAiAssistant),
                      ),
                    ),

                    _buildPlacesContent(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExploreError extends StatelessWidget {
  const _ExploreError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.wifi_off_rounded,
              size: 42.sp,
              color: scheme.onSurfaceVariant,
            ),
            SizedBox(height: 14.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            SizedBox(height: 18.h),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
