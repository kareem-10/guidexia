import 'generated_day_model.dart';

class GeneratedItineraryModel {
  final String destination;
  final DateTime startDate;
  final DateTime endDate;
  final int travelerCount;
  final String estimatedBudgetPerPerson;
  final String? coverImageUrl;
  final List<GeneratedDayModel> days;

  const GeneratedItineraryModel({
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.travelerCount,
    required this.estimatedBudgetPerPerson,
    this.coverImageUrl,
    required this.days,
  });

  factory GeneratedItineraryModel.fromJson(Map<String, dynamic> json) {
    return GeneratedItineraryModel(
      destination: json['destination'] ?? '',
      startDate: DateTime.tryParse(json['startDate'] ?? '') ?? DateTime.now(),
      endDate: DateTime.tryParse(json['endDate'] ?? '') ?? DateTime.now(),
      travelerCount: json['travelerCount'] ?? 1,
      estimatedBudgetPerPerson:
          json['estimatedBudgetPerPerson']?.toString() ?? '',
      coverImageUrl: json['coverImageUrl'],
      days: (json['days'] as List<dynamic>? ?? [])
          .map((day) => GeneratedDayModel.fromJson(day as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'destination': destination,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'travelerCount': travelerCount,
      'estimatedBudgetPerPerson': estimatedBudgetPerPerson,
      'coverImageUrl': coverImageUrl,
      'days': days.map((day) => day.toJson()).toList(),
    };
  }
}
