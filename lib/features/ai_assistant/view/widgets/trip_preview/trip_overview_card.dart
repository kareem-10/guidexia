import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tourist_app/features/ai_assistant/data/models/generated_itinerary_model.dart';

class TripOverviewCard extends StatelessWidget {
  final GeneratedItineraryModel itinerary;

  const TripOverviewCard({super.key, required this.itinerary});

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  int get _duration {
    final days = itinerary.endDate.difference(itinerary.startDate).inDays;
    return days < 0 ? 1 : days + 1;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(25.r),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(21.r),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  colors.primary,
                  colors.primary.withValues(alpha: 0.82),
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(9.r),
                      decoration: BoxDecoration(
                        color: colors.onPrimary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(13.r),
                      ),
                      child: Icon(
                        Icons.explore_rounded,
                        color: colors.onPrimary,
                        size: 22.sp,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 11.w,
                        vertical: 7.h,
                      ),
                      decoration: BoxDecoration(
                        color: colors.onPrimary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        'AI GENERATED',
                        style: TextStyle(
                          color: colors.onPrimary,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                Text(
                  'YOUR DESTINATION',
                  style: TextStyle(
                    color: colors.onPrimary.withValues(alpha: 0.75),
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.3,
                  ),
                ),

                SizedBox(height: 5.h),

                Text(
                  itinerary.destination,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: colors.onPrimary,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),

                SizedBox(height: 12.h),

                Row(
                  children: [
                    Icon(
                      Icons.calendar_month_rounded,
                      color: colors.onPrimary.withValues(alpha: 0.85),
                      size: 15.sp,
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        '${_formatDate(itinerary.startDate)} - ${_formatDate(itinerary.endDate)}',
                        style: TextStyle(
                          color: colors.onPrimary.withValues(alpha: 0.9),
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.all(15.r),
            child: Row(
              children: [
                Expanded(
                  child: _OverviewInfo(
                    icon: Icons.calendar_today_rounded,
                    label: 'Duration',
                    value: '$_duration days',
                  ),
                ),
                _verticalDivider(colors),
                Expanded(
                  child: _OverviewInfo(
                    icon: Icons.people_alt_rounded,
                    label: 'Travelers',
                    value: '${itinerary.travelerCount} people',
                  ),
                ),
                _verticalDivider(colors),
                Expanded(
                  child: _OverviewInfo(
                    icon: Icons.account_balance_wallet_rounded,
                    label: 'Per person',
                    value: itinerary.estimatedBudgetPerPerson.isEmpty
                        ? 'N/A'
                        : itinerary.estimatedBudgetPerPerson,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _verticalDivider(ColorScheme colors) {
    return Container(
      width: 1,
      height: 43.h,
      margin: EdgeInsets.symmetric(horizontal: 5.w),
      color: colors.outlineVariant.withValues(alpha: 0.6),
    );
  }
}

class _OverviewInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _OverviewInfo({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      children: [
        Icon(icon, color: colors.primary, size: 19.sp),
        SizedBox(height: 7.h),
        Text(
          label,
          textAlign: TextAlign.center,
          style: theme.textTheme.labelSmall?.copyWith(
            color: colors.onSurfaceVariant,
            fontSize: 9.sp,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.labelLarge?.copyWith(
            fontSize: 10.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
