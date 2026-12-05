class AiTripRequestModel {
  final String destination;
  final DateTime travelDate;
  final int travelerCount;
  final String budgetTier;
  final List<String> interests;

  const AiTripRequestModel({
    required this.destination,
    required this.travelDate,
    required this.travelerCount,
    required this.budgetTier,
    required this.interests,
  });

  Map<String, dynamic> toJson() {
    return {
      'destination': destination,
      'travelDate': travelDate.toIso8601String(),
      'travelerCount': travelerCount,
      'budgetTier': budgetTier,
      'interests': interests,
    };
  }
}
