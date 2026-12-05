class GeneratedItemModel {
  final String time;
  final String title;
  final String? description;
  final double? estimatedCost;
  final String? iconType;

  const GeneratedItemModel({
    required this.time,
    required this.title,
    this.description,
    this.estimatedCost,
    this.iconType,
  });

  factory GeneratedItemModel.fromJson(Map<String, dynamic> json) {
    return GeneratedItemModel(
      time: json['time'] ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      estimatedCost: (json['estimatedCost'] as num?)?.toDouble(),
      iconType: json['iconType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'time': time,
      'title': title,
      'description': description,
      'estimatedCost': estimatedCost,
      'iconType': iconType,
    };
  }
}
