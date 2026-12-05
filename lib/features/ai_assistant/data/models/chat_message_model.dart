class ChatMessageModel {
  final String role;
  final String content;
  final DateTime timestamp;

  const ChatMessageModel({
    required this.role,
    required this.content,
    required this.timestamp,
  });

  bool get isUser => role.toLowerCase() == 'user';

  bool get isAssistant => role.toLowerCase() == 'assistant';

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      role: json['role']?.toString() ?? 'Assistant',
      content: json['content']?.toString() ?? '',
      timestamp:
          DateTime.tryParse(json['timestamp']?.toString() ?? '') ??
          DateTime.now(),
    );
  }
}
