class TripModel {
  final int id;
  final String title;
  final String location;
  final String date;
  final String endDate;
  final String status;
  final int travelerCount;
  final String imageUrl;
  final String estimatedBudgetPerPerson;
  final bool isAiGenerated;
  final List<TripDayModel> tripDays;

  const TripModel({
    required this.id,
    required this.title,
    required this.location,
    required this.date,
    required this.endDate,
    required this.status,
    required this.travelerCount,
    required this.imageUrl,
    required this.estimatedBudgetPerPerson,
    required this.isAiGenerated,
    this.tripDays = const [],
  });

  factory TripModel.fromJson(Map<String, dynamic> json) {
    return TripModel(
      id: json['id'] ?? 0,
      title: json['name']?.toString() ?? '',
      location: json['destination']?.toString() ?? '',
      date: json['startDate']?.toString() ?? '',
      endDate: json['endDate']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      travelerCount: json['travelerCount'] ?? 0,
      imageUrl: json['coverImageUrl']?.toString() ?? '',
      estimatedBudgetPerPerson:
          json['estimatedBudgetPerPerson']?.toString() ?? '',
      isAiGenerated: json['isAiGenerated'] ?? false,
      tripDays: (json['tripDays'] as List<dynamic>? ?? [])
          .map((day) => TripDayModel.fromJson(day as Map<String, dynamic>))
          .toList(),
    );
  }
}

class TripItineraryItemModel {
  final int id;
  final String startTime;
  final String title;
  final String description;
  final double? estimatedCost;
  final String iconType;
  final String itemType;

  const TripItineraryItemModel({
    required this.id,
    required this.startTime,
    required this.title,
    required this.description,
    this.estimatedCost,
    required this.iconType,
    required this.itemType,
  });

  factory TripItineraryItemModel.fromJson(Map<String, dynamic> json) {
    return TripItineraryItemModel(
      id: json['id'] ?? 0,
      startTime: json['startTime']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      estimatedCost: (json['estimatedCost'] as num?)?.toDouble(),
      iconType: json['iconType']?.toString() ?? '',
      itemType: json['itemType']?.toString() ?? '',
    );
  }
}

class TripDayModel {
  final int id;
  final int dayNumber;
  final String date;
  final String dayTitle;
  final List<TripItineraryItemModel> itineraryItems;

  const TripDayModel({
    required this.id,
    required this.dayNumber,
    required this.date,
    required this.dayTitle,
    required this.itineraryItems,
  });

  factory TripDayModel.fromJson(Map<String, dynamic> json) {
    return TripDayModel(
      id: json['id'] ?? 0,
      dayNumber: json['dayNumber'] ?? 0,
      date: json['date']?.toString() ?? '',
      dayTitle: json['dayTitle']?.toString() ?? '',
      itineraryItems: (json['itineraryItems'] as List<dynamic>? ?? [])
          .map(
            (item) =>
                TripItineraryItemModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
    );
  }
}
