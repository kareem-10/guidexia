import 'package:flutter/material.dart';
import 'package:tourist_app/features/profile/data/models/trip_model.dart';

class TripDetailsHelpers {
  TripDetailsHelpers._();

  static IconData dayIcon(TripDayModel day) {
    final value = [
      day.dayTitle,
      ...day.itineraryItems.map(
        (item) => '${item.title} ${item.iconType} ${item.itemType}',
      ),
    ].join(' ').toLowerCase();

    if (value.contains('pyramid') ||
        value.contains('museum') ||
        value.contains('historic') ||
        value.contains('culture')) {
      return Icons.account_balance_rounded;
    }

    if (value.contains('beach') ||
        value.contains('sea') ||
        value.contains('swim') ||
        value.contains('island')) {
      return Icons.beach_access_rounded;
    }

    if (value.contains('food') ||
        value.contains('restaurant') ||
        value.contains('dining')) {
      return Icons.restaurant_rounded;
    }

    if (value.contains('shopping')) {
      return Icons.shopping_bag_rounded;
    }

    if (value.contains('hiking') ||
        value.contains('nature') ||
        value.contains('mountain')) {
      return Icons.landscape_rounded;
    }

    if (value.contains('transport') ||
        value.contains('flight') ||
        value.contains('car')) {
      return Icons.directions_car_rounded;
    }

    if (value.contains('hotel') ||
        value.contains('stay') ||
        value.contains('accommodation')) {
      return Icons.hotel_rounded;
    }

    return Icons.explore_rounded;
  }

  static IconData activityIcon(String iconType, String itemType) {
    final value = '$iconType $itemType'.toLowerCase();

    if (value.contains('food') ||
        value.contains('restaurant') ||
        value.contains('dining')) {
      return Icons.restaurant_rounded;
    }

    if (value.contains('hotel') ||
        value.contains('stay') ||
        value.contains('accommodation')) {
      return Icons.hotel_rounded;
    }

    if (value.contains('transport') ||
        value.contains('flight') ||
        value.contains('car')) {
      return Icons.directions_car_rounded;
    }

    if (value.contains('museum') || value.contains('culture')) {
      return Icons.museum_rounded;
    }

    if (value.contains('beach') || value.contains('swim')) {
      return Icons.beach_access_rounded;
    }

    if (value.contains('shopping')) {
      return Icons.shopping_bag_rounded;
    }

    if (value.contains('walk') || value.contains('hiking')) {
      return Icons.directions_walk_rounded;
    }

    return Icons.place_rounded;
  }

  static String formatDate(String value) {
    final date = DateTime.tryParse(value);

    if (date == null) return value;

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

    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
