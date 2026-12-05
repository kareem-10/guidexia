import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tourist_app/features/ai_assistant/view/widgets/trip_preview/trip_day_card.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/trip_preview/trip_overview_card.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/trip_preview/trip_save_button.dart';
import 'package:tourist_app/features/ai_assistant/view_model/cubit/ai_cubit.dart';
import 'package:tourist_app/features/ai_assistant/view_model/cubit/ai_state.dart';

class TripPreviewScreen extends StatelessWidget {
  const TripPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return BlocConsumer<AiCubit, AiState>(
      listenWhen: (previous, current) =>
          previous.savedTripId != current.savedTripId ||
          previous.errorMessage != current.errorMessage,
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                behavior: SnackBarBehavior.floating,
              ),
            );
        }
      },
      builder: (context, state) {
        final itinerary = state.generatedItinerary;

        if (itinerary == null) {
          return Scaffold(
            backgroundColor: colors.surface,
            appBar: AppBar(title: const Text('Trip Preview')),
            body: Center(
              child: Text(
                'No generated trip to preview.',
                style: TextStyle(color: colors.onSurfaceVariant),
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: colors.surface,
          appBar: AppBar(
            backgroundColor: colors.surface,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            title: const Text(
              'Your Trip Preview',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            centerTitle: false,
          ),
          body: ListView(
            padding: EdgeInsets.fromLTRB(18.w, 10.h, 18.w, 28.h),
            children: [
              TripOverviewCard(itinerary: itinerary),

              SizedBox(height: 28.h),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 4.w,
                    height: 25.h,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your itinerary',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          'A day-by-day plan made for you',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 11.w,
                      vertical: 7.h,
                    ),
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: 0.09),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      '${itinerary.days.length} days',
                      style: TextStyle(
                        color: colors.primary,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 17.h),

              ...itinerary.days.map(
                (day) => Padding(
                  padding: EdgeInsets.only(bottom: 14.h),
                  child: TripDayCard(day: day),
                ),
              ),

              SizedBox(height: 12.h),

              TripSaveButton(
                isSaving: state.isSavingTrip,
                isSaved: state.savedTripId != null,
                onPressed: () {
                  context.read<AiCubit>().saveGeneratedTrip();
                },
              ),

              SizedBox(height: 12.h),

              Center(
                child: Text(
                  state.savedTripId != null
                      ? 'You can find this trip in My Trips.'
                      : 'Save your trip to add it to My Trips.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontSize: 11.sp,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
