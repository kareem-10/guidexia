import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InterestsSelector extends StatelessWidget {
  final List<String> selectedInterests;
  final ValueChanged<List<String>> onChanged;

  const InterestsSelector({
    super.key,
    required this.selectedInterests,
    required this.onChanged,
  });

  // These are selectable suggestions sent as strings to the backend.
  static const interests = [
    'Food & drink',
    'Nature',
    'History',
    'Culture',
    'Adventure',
    'Shopping',
    'Relaxation',
    'Beaches',
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What are you interested in?',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 5.h),
        Text(
          'Choose one or more interests',
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
        ),
        SizedBox(height: 12.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: interests.map((interest) {
            final selected = selectedInterests.contains(interest);

            return FilterChip(
              label: Text(interest),
              selected: selected,
              showCheckmark: false,
              onSelected: (value) {
                final updated = [...selectedInterests];

                if (value) {
                  updated.add(interest);
                } else {
                  updated.remove(interest);
                }

                onChanged(updated);
              },
              selectedColor: colors.primary.withValues(alpha: 0.12),
              side: BorderSide(
                color: selected ? colors.primary : colors.outlineVariant,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              labelStyle: TextStyle(
                color: selected ? colors.primary : colors.onSurface,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
