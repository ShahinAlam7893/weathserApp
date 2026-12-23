import 'package:garibook_test_app/core/service/location_service.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:riverpod/riverpod.dart';


final locationServiceProvider = Provider((ref){
  return LocationService();
});

final locationProvider = FutureProvider(
  (ref) async {
    final locationService = ref.watch(locationServiceProvider);
    return await locationService.getCurrentPosition();
  },
  retry: (retryCount, error) => null,
);



class SelectedLocation extends Notifier<LatLng?> {
  @override
  LatLng? build() => null;

  void select(LatLng location) => state = location;
  void clear() => state = null;
}

final selectedLocationProvider =
    NotifierProvider<SelectedLocation, LatLng?>(SelectedLocation.new);

final activeLocationProvider = FutureProvider<LatLng>((ref) async {
  final selected = ref.watch(selectedLocationProvider);
  if (selected != null) return selected;

  final position = await ref.watch(locationProvider.future);
  return LatLng(position.latitude, position.longitude);
});
