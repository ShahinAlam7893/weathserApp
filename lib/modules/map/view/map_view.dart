import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garibook_test_app/modules/home/providers/location_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapView extends ConsumerStatefulWidget {
  const MapView({super.key});

  @override
  ConsumerState<MapView> createState() => _MapViewState();
}

class _MapViewState extends ConsumerState<MapView> {
  final _controller = Completer<GoogleMapController>();

  static const _dhaka = LatLng(23.7104, 90.4074);

  late LatLng _pinPosition;

  @override
  void initState() {
    super.initState();
    final selected = ref.read(selectedLocationProvider);
    _pinPosition = selected ?? _dhaka;

    if (selected == null) _goToCurrentLocation();
  }

  Future<void> _moveTo(LatLng target) async {
    final controller = await _controller.future;
    if (!mounted) return;
    await controller.animateCamera(CameraUpdate.newLatLngZoom(target, 15));
  }

  Future<void> _goToCurrentLocation({bool refresh = false}) async {
    try {
      final position = await (refresh
          ? ref.refresh(locationProvider.future)
          : ref.read(locationProvider.future));
      if (!mounted) return;
      await _moveTo(LatLng(position.latitude, position.longitude));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  void _confirmLocation() {
    ref.read(selectedLocationProvider.notifier).select(_pinPosition);
    context.pop();
  }

  void _useMyLocation() {
    ref.read(selectedLocationProvider.notifier).clear();
    ref.invalidate(locationProvider);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(locationProvider).isLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Select Location')),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _pinPosition,
              zoom: 14,
            ),
            onMapCreated: (controller) {
              if (!_controller.isCompleted) _controller.complete(controller);
            },
            onCameraMove: (position) => _pinPosition = position.target,
            onTap: _moveTo,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
          ),
          const IgnorePointer(
            child: Center(
              child: Padding(
                padding: EdgeInsets.only(bottom: 48),
                child: Icon(Icons.location_pin, size: 48, color: Colors.red),
              ),
            ),
          ),
          if (isLoading) const LinearProgressIndicator(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _goToCurrentLocation(refresh: true),
        child: const Icon(Icons.my_location),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _confirmLocation,
                  icon: const Icon(Icons.cloud_outlined),
                  label: const Text(
                    'Get Weather for This Location',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  onPressed: _useMyLocation,
                  icon: const Icon(Icons.my_location, size: 19),
                  label: const Text(
                    'Use My Current Location',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.blue,
                    side: const BorderSide(color: Colors.blue, width: 1.2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
