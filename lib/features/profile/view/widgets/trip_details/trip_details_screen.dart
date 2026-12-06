import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/features/profile/data/models/trip_model.dart';
import 'package:tourist_app/features/profile/view/widgets/trip_details/empty_itinerary.dart';
import 'package:tourist_app/features/profile/view/widgets/trip_details/trip_day_section.dart';
import 'package:tourist_app/features/profile/view/widgets/trip_details/trip_header.dart';

class TripDetailsScreen extends StatelessWidget {
  final TripModel trip;

  const TripDetailsScreen({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: scheme.surface,
      appBar: AppBar(
        title: const Text('Trip Details'),
        centerTitle: true,
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(18.w, 12.h, 18.w, 30.h),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                TripHeader(trip: trip),
                verticalSpace(25),
                Row(
                  children: [
                    Icon(
                      Icons.route_rounded,
                      color: scheme.primary,
                      size: 21.sp,
                    ),
                    horizontalSpace(8),
                    Text(
                      'Your itinerary',
                      style: TextStyle(
                        fontSize: 19.sp,
                        fontWeight: FontWeight.w800,
                        color: scheme.onSurface,
                      ),
                    ),
                  ],
                ),
                verticalSpace(14),
                if (trip.tripDays.isEmpty)
                  const EmptyItinerary()
                else
                  ...trip.tripDays.map((day) => TripDaySection(day: day)),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
