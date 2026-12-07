class ChatSessionModel {
  final int id;
  final String? title;
  final String? lastMessage;
  final DateTime updatedAt;

  const ChatSessionModel({
    required this.id,
    this.title,
    this.lastMessage,
    required this.updatedAt,
  });

  factory ChatSessionModel.fromJson(Map<String, dynamic> json) {
    return ChatSessionModel(
      id: json['id'] as int,
      title: json['title']?.toString(),
      lastMessage: json['lastMessage']?.toString(),
      updatedAt:
          DateTime.tryParse(json['updatedAt']?.toString() ?? '') ??
          DateTime.now(),
    );
  }
}
