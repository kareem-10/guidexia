import 'package:flutter/material.dart';
import 'package:tourist_app/features/profile/view/widgets/profile_menu_data.dart';
import 'package:tourist_app/features/profile/view/widgets/profile_menu_item.dart';

class ProfileMenuSection extends StatelessWidget {
  final List<ProfileMenuData> items;

  const ProfileMenuSection({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.65),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            ProfileMenuItem(item: items[i]),
            if (i != items.length - 1)
              Divider(
                height: 1,
                thickness: 0.7,
                color: scheme.outlineVariant.withValues(alpha: 0.65),
                indent: 66,
                endIndent: 14,
              ),
          ],
        ],
      ),
    );
  }
}
