import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:tourist_app/features/ai_assistant/data/models/chat_message_model.dart';
import 'package:tourist_app/features/ai_assistant/data/repos/ai_repository.dart';
import 'package:tourist_app/features/ai_assistant/view_model/cubit/ai_error_mapper.dart';
import 'package:tourist_app/features/ai_assistant/view_model/cubit/ai_state.dart';

class AiCubit extends Cubit<AiState> {
  final AiRepository aiRepository;

  AiCubit(this.aiRepository) : super(const AiState());

  // Send message to AI
  Future<void> sendMessage(String content) async {
    final message = content.trim();

    if (message.isEmpty || state.isSending || isClosed) return;

    final userMessage = ChatMessageModel(
      role: 'User',
      content: message,
      timestamp: DateTime.now(),
    );

    emit(
      state.copyWith(
        messages: [...state.messages, userMessage],
        isSending: true,
        clearError: true,
      ),
    );

    final result = await aiRepository.sendMessage(
      content: message,
      sessionId: state.sessionId,
    );

    // The screen may have been closed while waiting for the API.
    if (isClosed) return;

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            isSending: false,
            errorMessage: AiErrorMapper.map(failure),
          ),
        );
      },
      (response) {
        final assistantMessage = ChatMessageModel(
          role: 'Assistant',
          content: response.reply,
          timestamp: response.timestamp,
        );

        emit(
          state.copyWith(
            sessionId: response.sessionId,
            messages: [...state.messages, assistantMessage],
            isSending: false,
            clearError: true,
          ),
        );
        loadChatSessions(force: true);
      },
    );
  }

  // Load chat history
  Future<void> loadChatHistory(int sessionId) async {
    if (state.isLoadingHistory || isClosed) return;

    emit(state.copyWith(isLoadingHistory: true, clearError: true));

    final result = await aiRepository.getChatHistory(sessionId: sessionId);

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            isLoadingHistory: false,
            errorMessage: AiErrorMapper.map(failure),
          ),
        );
      },
      (messages) {
        emit(
          state.copyWith(
            messages: messages,
            sessionId: sessionId,
            isLoadingHistory: false,
            clearError: true,
          ),
        );
      },
    );
  }

  // Start a new chat
  void startNewChat() {
    if (isClosed) return;

    emit(
      AiState(
        chatSessions: state.chatSessions,
        isLoadingSessions: state.isLoadingSessions,
      ),
    );
  }

  // Clear current error
  void clearError() {
    if (isClosed) return;

    emit(state.copyWith(clearError: true));
  }

  // Generate a new AI itinerary
  Future<void> generateTrip({
    required String destination,
    required DateTime travelDate,
    required int travelerCount,
    required String budgetTier,
    required List<String> interests,
  }) async {
    if (state.isGeneratingTrip || state.isSavingTrip || isClosed) return;

    emit(
      state.copyWith(
        isGeneratingTrip: true,
        clearError: true,
        clearGeneratedItinerary: true,
        clearSavedTripId: true,
      ),
    );

    final result = await aiRepository.generateTrip(
      destination: destination,
      travelDate: travelDate,
      travelerCount: travelerCount,
      budgetTier: budgetTier,
      interests: interests,
    );

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            isGeneratingTrip: false,
            errorMessage: AiErrorMapper.map(failure),
          ),
        );
      },
      (itinerary) {
        emit(
          state.copyWith(
            generatedItinerary: itinerary,
            isGeneratingTrip: false,
            clearError: true,
          ),
        );
      },
    );
  }

  Future<void> loadChatSessions({bool force = false}) async {
    if ((state.isLoadingSessions && !force) || isClosed) return;

    emit(state.copyWith(isLoadingSessions: true, clearError: true));

    final result = await aiRepository.getChatSessions();

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            isLoadingSessions: false,
            errorMessage: AiErrorMapper.map(failure),
          ),
        );
      },
      (sessions) {
        emit(
          state.copyWith(
            chatSessions: sessions,
            isLoadingSessions: false,
            clearError: true,
          ),
        );
      },
    );
  }

  Future<void> selectChatSession(int sessionId) async {
    if (state.isLoadingHistory ||
        state.isSending ||
        state.sessionId == sessionId ||
        isClosed) {
      return;
    }

    await loadChatHistory(sessionId);
  }

  // Save the generated itinerary only once
  Future<void> saveGeneratedTrip() async {
    final itinerary = state.generatedItinerary;

    if (itinerary == null ||
        state.isSavingTrip ||
        state.isGeneratingTrip ||
        state.savedTripId != null ||
        isClosed) {
      return;
    }

    emit(state.copyWith(isSavingTrip: true, clearError: true));

    final result = await aiRepository.saveTrip(itinerary: itinerary);

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            isSavingTrip: false,
            errorMessage: AiErrorMapper.map(failure),
          ),
        );
      },
      (tripId) {
        emit(
          state.copyWith(
            isSavingTrip: false,
            savedTripId: tripId,
            clearError: true,
          ),
        );
      },
    );
  }
}
