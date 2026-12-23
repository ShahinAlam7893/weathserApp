import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapCard extends StatelessWidget {
  const MapCard({super.key, required this.location, required this.title});

  final String title;
  final LatLng location;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:  () {
        context.pushNamed('map_screen');
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [Colors.white.withValues(alpha: 0.25), Colors.white.withValues(alpha: 0.05)],
          ),
          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
          
        ),
      
        child: Column(
          children: [
            Card(
              // elevation: 4,
              margin: const EdgeInsets.all(14),
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(16)
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 220,
                    child: GoogleMap(
                      
                      initialCameraPosition: CameraPosition(
                        target: location,
                        zoom: 19
                        ),
                        markers: {
                          Marker(
                            markerId: MarkerId(title), 
                            position: location
                            )
                        },
            
                      ),
                  ),
                  
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
               margin: EdgeInsets.all(10),
              child: Text('Explore the world'),
            ),
          )
          ],
        ),
      ),
    );
  }
}