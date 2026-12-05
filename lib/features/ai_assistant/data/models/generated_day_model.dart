import 'generated_item_model.dart';

class GeneratedDayModel {
  final int dayNumber;
  final DateTime date;
  final String? dayTitle;
  final List<GeneratedItemModel> items;

  const GeneratedDayModel({
    required this.dayNumber,
    required this.date,
    this.dayTitle,
    required this.items,
  });

  factory GeneratedDayModel.fromJson(Map<String, dynamic> json) {
    return GeneratedDayModel(
      dayNumber: json['dayNumber'] ?? 0,
      date: DateTime.tryParse(json['date'] ?? '') ?? DateTime.now(),
      dayTitle: json['dayTitle'],
      items: (json['items'] as List<dynamic>? ?? [])
          .map(
            (item) => GeneratedItemModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dayNumber': dayNumber,
      'date': date.toIso8601String(),
      'dayTitle': dayTitle,
      'items': items.map((item) => item.toJson()).toList(),
    };
  }
}
