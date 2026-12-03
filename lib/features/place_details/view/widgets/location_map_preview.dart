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
  MapLibreMapController? _mapController;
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

  Future<void> _onStyleLoaded() async {
    final controller = _mapController;

    if (controller == null || !_hasCoordinates) return;

    try {
      final position = LatLng(widget.latitude!, widget.longitude!);

      await controller.addCircle(
        CircleOptions(
          geometry: position,
          circleRadius: 24,
          circleColor: '#0D9488',
          circleOpacity: 0.18,
          circleStrokeWidth: 0,
        ),
      );

      await controller.addCircle(
        CircleOptions(
          geometry: position,
          circleRadius: 10,
          circleColor: '#0D9488',
          circleOpacity: 1,
          circleStrokeColor: '#FFFFFF',
          circleStrokeWidth: 3,
        ),
      );
    } catch (error) {
      debugPrint('Map marker error: $error');
    }

    if (mounted) {
      setState(() => _mapLoaded = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_hasCoordinates) {
      return const LocationMapUnavailable();
    }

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
                key: const ValueKey('guidexia-map'),
                styleString: _mapStyle,
                initialCameraPosition: CameraPosition(
                  target: LatLng(widget.latitude!, widget.longitude!),
                  zoom: 15.5,
                ),
                onMapCreated: (controller) {
                  _mapController = controller;
                },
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

            Positioned(
              top: 12.h,
              left: 12.w,
              right: 12.w,
              child: LocationMapPlaceCard(placeName: widget.placeName),
            ),

            Positioned(
              left: 12.w,
              bottom: 12.h,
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
