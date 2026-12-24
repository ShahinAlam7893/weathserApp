
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:garibook_test_app/core/utils/app_theme.dart';
import 'package:garibook_test_app/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapCard extends StatelessWidget {
  const MapCard({
    super.key,
    required this.location,
    required this.title,
  });

  final String title;
  final LatLng location;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      // color: Colors.white.withValues(alpha: 0.08),
      color: context.color.surface,
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: Colors.white.withValues(alpha: 0.2),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.pushNamed(
          'map_screen',
          extra: location,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 200,
                child: GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: location,
                    zoom: 16,
                  ),
                  markers: {
                    Marker(
                      markerId: MarkerId(title),
                      position: location,
                    ),
                  },
                  zoomControlsEnabled: false,
                  myLocationButtonEnabled: false,
                  scrollGesturesEnabled: false,
                  zoomGesturesEnabled: false,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                l10n.exploreWorld,
                style: TextStyle(
                  color: context.color.primary,
                  fontSize: 16,
                ),
              ),
                  ),
                   Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: context.color.primary,
                    size: 16,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              
            ],
          ),
        ),
      ),
    );
  }
}
