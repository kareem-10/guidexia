class ImageUrlHelper {
  static const String _baseUrl = 'https://touristguide-api.runasp.net';

  static String? fixUrl(String? url) {
    if (url == null || url.trim().isEmpty) return null;

    final value = url.trim();

    // Fix localhost URLs returned by the backend.
    if (value.contains('localhost:7257')) {
      final uri = Uri.parse(value);

      return Uri.parse(_baseUrl).resolve(uri.path).toString();
    }

    return value;
  }
}
