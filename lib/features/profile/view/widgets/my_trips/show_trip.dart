import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/features/profile/data/models/trip_model.dart';
import 'package:tourist_app/features/profile/view/widgets/trip_details/trip_details_screen.dart';
import 'trip_card.dart';

void showTrips(
  BuildContext context, {
  required List<TripModel> upcomingTrips,
  required List<TripModel> pastTrips,
}) {
  final scheme = Theme.of(context).colorScheme;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: scheme.surface,
    builder: (_) {
      final isEmpty = upcomingTrips.isEmpty && pastTrips.isEmpty;

      return SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.72,
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 18.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'My Trips',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                    color: scheme.onSurface,
                  ),
                ),
                verticalSpace(5),
                Text(
                  'Your travel memories and upcoming adventures',
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                verticalSpace(20),

                if (isEmpty)
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.luggage_outlined,
                            size: 54.sp,
                            color: scheme.onSurfaceVariant.withValues(
                              alpha: 0.6,
                            ),
                          ),
                          verticalSpace(12),
                          Text(
                            'No trips yet',
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w700,
                              color: scheme.onSurface,
                            ),
                          ),
                          verticalSpace(5),
                          Text(
                            'Your future adventures will appear here.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  Expanded(
                    child: ListView(
                      children: [
                        if (upcomingTrips.isNotEmpty) ...[
                          _TripSectionTitle(
                            title: 'Upcoming trips',
                            count: upcomingTrips.length,
                          ),
                          ...upcomingTrips.map(
                            (trip) => TripCard(
                              trip: trip,
                              isPast: false,
                              onTap: () {
                                Navigator.of(context).pop();

                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        TripDetailsScreen(trip: trip),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                        if (pastTrips.isNotEmpty) ...[
                          verticalSpace(12),
                          _TripSectionTitle(
                            title: 'Past trips',
                            count: pastTrips.length,
                          ),
                          ...pastTrips.map(
                            (trip) => TripCard(
                              trip: trip,
                              isPast: true,
                              onTap: () {
                                Navigator.of(context).pop();

                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        TripDetailsScreen(trip: trip),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _TripSectionTitle extends StatelessWidget {
  final String title;
  final int count;

  const _TripSectionTitle({required this.title, required this.count});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(bottom: 11.h, top: 5.h),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
              color: scheme.onSurface,
            ),
          ),
          horizontalSpace(7),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
            decoration: BoxDecoration(
              color: scheme.primaryContainer.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              '$count',
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w700,
                color: scheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
