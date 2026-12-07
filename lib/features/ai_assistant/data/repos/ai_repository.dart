import 'package:dartz/dartz.dart';
import 'package:tourist_app/core/api/api_consumer.dart';
import 'package:tourist_app/core/api/end_ponits.dart';
import 'package:tourist_app/core/error/exceptions.dart';
import 'package:tourist_app/core/error/failure.dart';
import 'package:tourist_app/features/ai_assistant/data/models/chat_message_model.dart';
import 'package:tourist_app/features/ai_assistant/data/models/chat_response_model.dart';
import 'package:tourist_app/features/ai_assistant/data/models/chat_session_model.dart';
import 'package:tourist_app/features/ai_assistant/data/models/generated_itinerary_model.dart';

class AiRepository {
  final ApiConsumer apiConsumer;

  AiRepository(this.apiConsumer);

  Future<Either<Failure, ChatResponseModel>> sendMessage({
    required String content,
    int? sessionId,
  }) async {
    try {
      final response = await apiConsumer.post(
        EndPoints.aiChat,
        data: {'content': content, 'sessionId': sessionId},
      );

      final result = ChatResponseModel.fromJson(
        Map<String, dynamic>.from(response as Map),
      );

      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.errModel.errorMessage));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, List<ChatMessageModel>>> getChatHistory({
    required int sessionId,
  }) async {
    try {
      final response = await apiConsumer.get(
        EndPoints.aiChatHistory(sessionId),
      );

      final messages = (response as List)
          .map(
            (message) => ChatMessageModel.fromJson(
              Map<String, dynamic>.from(message as Map),
            ),
          )
          .toList();

      return Right(messages);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.errModel.errorMessage));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, GeneratedItineraryModel>> generateTrip({
    required String destination,
    required DateTime travelDate,
    required int travelerCount,
    required String budgetTier,
    required List<String> interests,
  }) async {
    try {
      final response = await apiConsumer.post(
        EndPoints.aiGenerateTrip,
        data: {
          'destination': destination,
          'travelDate': travelDate.toIso8601String(),
          'travelerCount': travelerCount,
          'budgetTier': budgetTier,
          'interests': interests,
        },
      );

      final itinerary = GeneratedItineraryModel.fromJson(
        Map<String, dynamic>.from(response as Map),
      );

      return Right(itinerary);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.errModel.errorMessage));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, int>> saveTrip({
    required GeneratedItineraryModel itinerary,
  }) async {
    try {
      final response = await apiConsumer.post(
        EndPoints.aiSaveTrip,
        data: itinerary.toJson(),
      );

      final tripId = response is int
          ? response
          : int.parse(response.toString());

      return Right(tripId);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.errModel.errorMessage));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, List<ChatSessionModel>>> getChatSessions() async {
    try {
      final response = await apiConsumer.get(EndPoints.aiChatSessions);

      final sessions = (response as List)
          .map(
            (session) => ChatSessionModel.fromJson(
              Map<String, dynamic>.from(session as Map),
            ),
          )
          .toList();

      return Right(sessions);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.errModel.errorMessage));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
