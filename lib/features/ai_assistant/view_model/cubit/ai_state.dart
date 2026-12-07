import 'package:tourist_app/features/ai_assistant/data/models/chat_message_model.dart';
import 'package:tourist_app/features/ai_assistant/data/models/chat_session_model.dart';
import 'package:tourist_app/features/ai_assistant/data/models/generated_itinerary_model.dart';

class AiState {
  final List<ChatMessageModel> messages;
  final int? sessionId;
  final bool isSending;
  final bool isLoadingHistory;
  final String? errorMessage;
  final GeneratedItineraryModel? generatedItinerary;
  final bool isGeneratingTrip;
  final bool isSavingTrip;
  final int? savedTripId;
  final List<ChatSessionModel> chatSessions;
  final bool isLoadingSessions;

  const AiState({
    this.messages = const [],
    this.sessionId,
    this.isSending = false,
    this.isLoadingHistory = false,
    this.errorMessage,
    this.generatedItinerary,
    this.isGeneratingTrip = false,
    this.isSavingTrip = false,
    this.savedTripId,
    this.chatSessions = const [],
    this.isLoadingSessions = false,
  });

  AiState copyWith({
    List<ChatMessageModel>? messages,
    int? sessionId,
    bool? isSending,
    bool? isLoadingHistory,
    String? errorMessage,
    bool clearSessionId = false,
    bool clearError = false,
    GeneratedItineraryModel? generatedItinerary,
    bool clearGeneratedItinerary = false,
    bool? isGeneratingTrip,
    bool? isSavingTrip,
    int? savedTripId,
    bool clearSavedTripId = false,
    List<ChatSessionModel>? chatSessions,
    bool? isLoadingSessions,
  }) {
    return AiState(
      messages: messages ?? this.messages,
      sessionId: clearSessionId ? null : sessionId ?? this.sessionId,
      isSending: isSending ?? this.isSending,
      isLoadingHistory: isLoadingHistory ?? this.isLoadingHistory,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      generatedItinerary: clearGeneratedItinerary
          ? null
          : generatedItinerary ?? this.generatedItinerary,
      isGeneratingTrip: isGeneratingTrip ?? this.isGeneratingTrip,
      isSavingTrip: isSavingTrip ?? this.isSavingTrip,
      savedTripId: clearSavedTripId ? null : savedTripId ?? this.savedTripId,
      chatSessions: chatSessions ?? this.chatSessions,
      isLoadingSessions: isLoadingSessions ?? this.isLoadingSessions,
    );
  }
}
