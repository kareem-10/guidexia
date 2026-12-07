import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

import 'location_map_directions_hint.dart';
import 'location_map_place_card.dart';
import 'location_map_unavailable.dart';

class LocationMapPreview extends StatefulWidget {
  final double? latitude;
  final double? longitude;
  final String placeName;
  final VoidCallback onTap;

  const LocationMapPreview({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.placeName,
    required this.onTap,
  });

  @override
  State<LocationMapPreview> createState() => _LocationMapPreviewState();
}

class _LocationMapPreviewState extends State<LocationMapPreview> {
  bool _mapLoaded = false;

  static const String _mapStyle =
      'https://tiles.openfreemap.org/styles/liberty';

  bool get _hasCoordinates {
    final lat = widget.latitude;
    final lng = widget.longitude;

    return lat != null &&
        lng != null &&
        lat.isFinite &&
        lng.isFinite &&
        lat >= -90 &&
        lat <= 90 &&
        lng >= -180 &&
        lng <= 180;
  }

  @override
  void didUpdateWidget(covariant LocationMapPreview oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.latitude != widget.latitude ||
        oldWidget.longitude != widget.longitude) {
      _mapLoaded = false;
    }
  }

  void _onStyleLoaded() {
    if (!mounted) return;

    setState(() => _mapLoaded = true);
  }

  @override
  Widget build(BuildContext context) {
    if (!_hasCoordinates) {
      return const LocationMapUnavailable();
    }

    final latitude = widget.latitude!;
    final longitude = widget.longitude!;

    return Container(
      height: 245.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 20,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24.r),
        child: Stack(
          children: [
            Positioned.fill(
              child: MapLibreMap(
                key: ValueKey('guidexia-map-$latitude-$longitude'),
                styleString: _mapStyle,
                initialCameraPosition: CameraPosition(
                  target: LatLng(latitude, longitude),
                  zoom: 15.5,
                ),
                onStyleLoadedCallback: _onStyleLoaded,
                onMapClick: (_, _) => widget.onTap(),
                compassEnabled: false,
                rotateGesturesEnabled: false,
                tiltGesturesEnabled: false,
                scrollGesturesEnabled: true,
                zoomGesturesEnabled: true,
                attributionEnabled: true,
                attributionButtonPosition:
                    AttributionButtonPosition.bottomRight,
                attributionButtonMargins: const Point(8, 8),
              ),
            ),

            // Native map controller is no longer needed
            // for displaying the location marker.
            const Positioned.fill(
              child: IgnorePointer(child: Center(child: _LocationMapMarker())),
            ),

            Positioned(
              top: 12,
              left: 12,
              right: 12,
              child: LocationMapPlaceCard(placeName: widget.placeName),
            ),

            Positioned(
              left: 12,
              bottom: 12,
              child: const LocationMapDirectionsHint(),
            ),

            if (!_mapLoaded)
              Positioned.fill(
                child: IgnorePointer(
                  child: Container(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    child: Center(
                      child: CircularProgressIndicator(
                        color: Theme.of(context).colorScheme.primary,
                        strokeWidth: 2.5,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _LocationMapMarker extends StatelessWidget {
  const _LocationMapMarker();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 54,
      height: 54,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF0D9488).withValues(alpha: 0.18),
            ),
          ),
          Container(
            width: 23,
            height: 23,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF0D9488),
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
