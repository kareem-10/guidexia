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

  Widget _section(Widget child, {double bottom = 16}) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.only(bottom: bottom.h),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 22.w),
            child: BlocBuilder<ExploreCubit, ExploreState>(
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ExploreHeader(),
                    SizedBox(height: 15.h),

                    SearchBarWidget(
                      controller: searchController,
                      hintText: 'Where do you want to explore?',
                      onChanged: (value) {
                        context.read<ExploreCubit>().searchPlaces(value);
                      },
                    ),
                    SizedBox(height: 15.h),

                    const CategoryList(),
                    SizedBox(height: 17.h),

                    Expanded(
                      child: CustomScrollView(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        slivers: [
                          _section(
                            AiAssistantEntryCard(onTap: _openAiAssistant),
                            bottom: 19,
                          ),

                          if (state is ExploreLoading)
                            SliverToBoxAdapter(child: const ExploreShimmer())
                          else if (state is ExploreFailure)
                            SliverFillRemaining(
                              hasScrollBody: false,
                              child: Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.wifi_off_rounded,
                                      size: 38.sp,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurfaceVariant,
                                    ),
                                    SizedBox(height: 12.h),
                                    Text(
                                      state.message,
                                      textAlign: TextAlign.center,
                                    ),
                                    SizedBox(height: 12.h),
                                    ElevatedButton(
                                      onPressed: () {
                                        context
                                            .read<ExploreCubit>()
                                            .getPlaces();
                                      },
                                      child: const Text('Retry'),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          else if (state is ExploreSuccess)
                            PlacesGrid(
                              pagingState: state.pagingState,
                              fetchNextPage: context
                                  .read<ExploreCubit>()
                                  .fetchNextPage,
                            )
                          else
                            const SliverToBoxAdapter(child: SizedBox.shrink()),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
