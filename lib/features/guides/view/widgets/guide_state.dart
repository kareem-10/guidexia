import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/widgets/search_bar_widget.dart';
import 'package:tourist_app/features/guides/data/models/guide_model.dart';
import 'package:tourist_app/features/guides/view/widgets/guides_empty_state.dart';
import 'package:tourist_app/features/guides/view/widgets/guides_error_state.dart';
import 'package:tourist_app/features/guides/view/widgets/guides_list.dart';
import 'package:tourist_app/features/guides/view/widgets/guides_shimmer.dart';
import 'package:tourist_app/features/guides/view_model/guide_cubit/guides_cubit.dart';
import 'package:tourist_app/features/guides/view_model/guide_cubit/guides_state.dart';

class GuideState extends StatefulWidget {
  const GuideState({super.key});

  @override
  State<GuideState> createState() => _GuideStateState();
}

class _GuideStateState extends State<GuideState> {
  String _query = '';

  List<GuideModel> _filterGuides(List<GuideModel> guides) {
    if (_query.isEmpty) return guides;

    return guides.where((guide) {
      final searchableText = [
        guide.fullName,
        guide.location,
        guide.languages,
        guide.specialties,
      ].join(' ').toLowerCase();

      return searchableText.contains(_query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(18.w, 6.h, 18.w, 16.h),
          child: SearchBarWidget(
            hintText: 'Search guides, languages, specialties...',
            onChanged: (value) {
              setState(() {
                _query = value.trim().toLowerCase();
              });
            },
          ),
        ),

        Expanded(
          child: BlocBuilder<GuidesCubit, GuidesState>(
            builder: (context, state) {
              if (state is GuidesLoading || state is GuidesInitial) {
                return const GuidesShimmer();
              }

              if (state is GuidesFailure) {
                return GuidesErrorState(
                  message: state.message,
                  onRetry: () {
                    FocusManager.instance.primaryFocus?.unfocus();
                    context.read<GuidesCubit>().loadGuides();
                  },
                );
              }

              if (state is GuidesSuccess) {
                final guides = _filterGuides(state.guides);

                if (guides.isEmpty) {
                  return const GuidesEmptyState();
                }

                return GuidesList(guides: guides);
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
