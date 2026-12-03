import 'package:url_launcher/url_launcher.dart';

class MapLauncherHelper {
  static Future<bool> openDirections({
    required double? latitude,
    required double? longitude,
  }) async {
    if (latitude == null || longitude == null) {
      return false;
    }

    if (!latitude.isFinite ||
        !longitude.isFinite ||
        latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      return false;
    }

    final uri = Uri.https('www.google.com', '/maps/dir/', {
      'api': '1',
      'destination': '$latitude,$longitude',
    });

    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
