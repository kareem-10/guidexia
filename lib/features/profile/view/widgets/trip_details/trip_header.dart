import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourist_app/core/helpers/spacing.dart';
import 'package:tourist_app/features/profile/data/models/trip_model.dart';

class TripHeader extends StatelessWidget {
  final TripModel trip;

  const TripHeader({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [scheme.primary, scheme.primary.withValues(alpha: 0.78)],
        ),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.auto_awesome_rounded,
                color: Colors.white.withValues(alpha: 0.9),
                size: 15.sp,
              ),
              horizontalSpace(6),
              Text(
                trip.isAiGenerated ? 'AI GENERATED TRIP' : 'MY TRIP',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
              const Spacer(),
              Icon(
                Icons.luggage_rounded,
                color: Colors.white.withValues(alpha: 0.85),
                size: 23.sp,
              ),
            ],
          ),
          verticalSpace(18),
          Text(
            trip.title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 23.sp,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
          verticalSpace(8),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                color: Colors.white.withValues(alpha: 0.85),
                size: 16.sp,
              ),
              horizontalSpace(4),
              Expanded(
                child: Text(
                  trip.location,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 12.sp,
                  ),
                ),
              ),
            ],
          ),
          verticalSpace(18),
          Divider(color: Colors.white.withValues(alpha: 0.25), height: 1),
          verticalSpace(16),
          Row(
            children: [
              _HeaderInfo(
                icon: Icons.calendar_month_rounded,
                label: 'Duration',
                value: '${trip.tripDays.length} Days',
              ),
              _HeaderInfo(
                icon: Icons.people_alt_outlined,
                label: 'Travelers',
                value: '${trip.travelerCount}',
              ),
              _HeaderInfo(
                icon: Icons.payments_outlined,
                label: 'Budget / person',
                value: trip.estimatedBudgetPerPerson.isEmpty
                    ? 'Not specified'
                    : trip.estimatedBudgetPerPerson,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeaderInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _HeaderInfo({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white.withValues(alpha: 0.85), size: 18.sp),
          verticalSpace(7),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.75),
              fontSize: 9.sp,
            ),
          ),
          verticalSpace(3),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white,
              fontSize: 11.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
