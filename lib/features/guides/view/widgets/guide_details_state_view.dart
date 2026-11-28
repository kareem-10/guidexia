import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourist_app/features/guides/view/widgets/details/guide_details_error.dart';
import 'package:tourist_app/features/guides/view/widgets/details/guide_details_loading.dart';
import 'package:tourist_app/features/guides/view/widgets/guide_details_content.dart';
import 'package:tourist_app/features/guides/view_model/guide_details_cubit/guide_details_cubit.dart';
import 'package:tourist_app/features/guides/view_model/guide_details_cubit/guide_details_state.dart'
    hide GuideDetailsLoading;

class GuideDetailsStateView extends StatelessWidget {
  final int guideId;

  const GuideDetailsStateView({super.key, required this.guideId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GuideDetailsCubit, GuideDetailsState>(
      builder: (context, state) {
        if (state is GuideDetailsLoading) {
          return const GuideDetailsLoading();
        }

        if (state is GuideDetailsFailure) {
          return GuideDetailsError(
            message: state.message,
            onRetry: () {
              context.read<GuideDetailsCubit>().loadGuideDetails(guideId);
            },
          );
        }

        if (state is GuideDetailsSuccess) {
          return GuideDetailsContent(guide: state.guide);
        }

        return const SizedBox.shrink();
      },
    );
  }
}
