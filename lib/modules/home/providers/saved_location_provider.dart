import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garibook_test_app/core/data/saved_location.dart';
import 'package:garibook_test_app/core/network/api_client.dart';
import 'package:garibook_test_app/modules/home/providers/location_provider.dart';
import 'package:garibook_test_app/modules/home/repo/saved_location_repository.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(),
);

final locationRepositoryProvider = Provider<SavedLocationRepository>((ref) {
  return SavedLocationRepository(
    apiClient: ApiClient(),
    prefs: ref.watch(sharedPreferencesProvider),
  );
});

class SavedLocationNotifier extends Notifier<List<SavedLocation>> {
  SavedLocationRepository get _repository =>
      ref.read(locationRepositoryProvider);

  @override
  List<SavedLocation> build() => _repository.getSavedLocations();

  Future<void> add(SavedLocation location) async {
    if (state.any((e) => e.id == location.id)) return;
    state = [...state, location];
    await _repository.saveLocations(state);
  }

  Future<void> remove(int id) async {
    final selected = ref.read(selectedLocationProvider);
    final isSelected = state.any(
      (e) => e.id == id && LatLng(e.latitude, e.longitude) == selected,
    );
    if (isSelected) ref.read(selectedLocationProvider.notifier).clear();

    state = state.where((e) => e.id != id).toList();
    await _repository.saveLocations(state);
  }
}

final savedLocationsProvider =
    NotifierProvider<SavedLocationNotifier, List<SavedLocation>>(
      SavedLocationNotifier.new,
    );

final locationSearchProvider = FutureProvider.autoDispose
    .family<List<SavedLocation>, String>((ref, query) async {
      if (query.trim().length < 2) return [];
      return ref
          .watch(locationRepositoryProvider)
          .searchLocations(query.trim());
    });
