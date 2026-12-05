class ChatResponseModel {
  final int sessionId;
  final String reply;
  final DateTime timestamp;

  const ChatResponseModel({
    required this.sessionId,
    required this.reply,
    required this.timestamp,
  });

  factory ChatResponseModel.fromJson(Map<String, dynamic> json) {
    return ChatResponseModel(
      sessionId: json['sessionId'] as int,
      reply: json['reply']?.toString() ?? '',
      timestamp: DateTime.parse(json['timestamp'].toString()),
    );
  }
}
