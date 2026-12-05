import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'suggestion_card.dart';

class WelcomeSection extends StatelessWidget {
  final ValueChanged<String> onSuggestionTap;
  final VoidCallback onPlanTripTap;

  const WelcomeSection({
    super.key,
    required this.onSuggestionTap,
    required this.onPlanTripTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          verticalSpace(32),

          Center(
            child: Container(
              width: 86.w,
              height: 86.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    colors.primary.withValues(alpha: 0.18),
                    colors.tertiary.withValues(alpha: 0.08),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Icon(
                Icons.travel_explore_rounded,
                size: 42.sp,
                color: colors.primary,
              ),
            ),
          ),

          verticalSpace(25),

          Center(
            child: Column(
              children: [
                Text(
                  'Where will we go today?',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.8,
                  ),
                ),
                verticalSpace(10),
                Text(
                  'Discover amazing destinations, plan unforgettable trips, '
                  'and let me be your travel companion.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),

          verticalSpace(34),

          Text(
            'EXPLORE WHAT I CAN DO',
            style: theme.textTheme.labelMedium?.copyWith(
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              fontSize: 10.sp,
            ),
          ),

          verticalSpace(14),

          SuggestionCard(
            icon: Icons.explore_rounded,
            title: 'Discover destinations',
            subtitle: 'Find beautiful places worth visiting',
            onTap: () => onSuggestionTap(
              'Suggest beautiful destinations to visit in Egypt.',
            ),
          ),

          verticalSpace(11),

          SuggestionCard(
            icon: Icons.luggage_rounded,
            title: 'Plan my next trip',
            subtitle: 'Create a personalized travel itinerary',
            onTap: onPlanTripTap,
          ),

          verticalSpace(11),

          SuggestionCard(
            icon: Icons.local_activity_rounded,
            title: 'Find activities',
            subtitle: 'Discover exciting things to do',
            onTap: () => onSuggestionTap(
              'Recommend exciting activities for my next trip.',
            ),
          ),

          verticalSpace(11),

          SuggestionCard(
            icon: Icons.lightbulb_outline_rounded,
            title: 'Travel inspiration',
            subtitle: 'Give me ideas for my next adventure',
            onTap: () => onSuggestionTap('Give me some unique travel ideas.'),
          ),

          verticalSpace(25),
        ],
      ),
    );
  }
}
