class EndPoints {
  static String baseUrl = "https://touristguide-api.runasp.net/api/";
  static String signIn = "Auth/login";
  static String signUp = "Auth/register";
  static const String getUserData = "Profile";
  static const String places = "Places";
  static const String guides = 'Guides';
  static String guideById(int id) => 'Guides/$id';
  static String placeActivities(int id) => 'Places/$id/activities';
  static const String trips = "Trips";

  static const String reviews = 'Reviews';
  static String reviewById(int id) => 'Reviews/$id';

  static const String favorites = 'Favorites';
  static const String favoritesToggle = 'Favorites/toggle';
  static const String favoritesCheck = 'Favorites/check';

  static const String aiChat = 'Ai/chat';
  static String aiChatHistory(int sessionId) => 'Ai/chat/$sessionId/history';
  static const String aiGenerateTrip = 'Ai/generate-trip';
  static const String aiSaveTrip = 'Ai/save-trip';
  static const String aiPreferences = 'Ai/preferences';
  static const String aiChatSessions = 'Ai/chat/sessions';
}

class ApiKey {
  static const String status = "status";
  static const String errorMessage = "ErrorMessage";
  static const String message = "message";

  static const String email = "email";
  static const String password = "password";
  static const String confirmPassword = "confirmPassword";

  static const String token = "token";
  static const String userId = "userId";
  static const String id = "id";

  static const String firstName = "firstName";
  static const String lastName = "lastName";
  static const String name = "name";
  static const String role = 'role';
  static const String phone = "phone";
  static const String location = "location";
  static const String profilePic = "profilePic";
  static const String expiresAt = "expiresAt";
}
