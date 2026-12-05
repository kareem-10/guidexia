class AiErrorMapper {
  AiErrorMapper._();

  static String map(Object failure) {
    final error = failure.toString().toLowerCase();

    if (error.contains('503') ||
        error.contains('high demand') ||
        error.contains('unavailable') ||
        error.contains('resource_exhausted')) {
      return 'The AI assistant is temporarily busy. Please try again in a moment.';
    }

    if (error.contains('socketexception') ||
        error.contains('connection refused') ||
        error.contains('failed host lookup') ||
        error.contains('connection timeout')) {
      return 'No internet connection. Please check your connection and try again.';
    }

    if (error.contains('401') || error.contains('unauthorized')) {
      return 'Your session has expired. Please log in again.';
    }

    if (error.contains('500') ||
        error.contains('502') ||
        error.contains('504')) {
      return 'Something went wrong on our server. Please try again later.';
    }

    return 'Something went wrong. Please try again.';
  }
}
