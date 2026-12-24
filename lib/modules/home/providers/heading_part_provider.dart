import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garibook_test_app/modules/home/providers/location_provider.dart';
import 'package:geocoding/geocoding.dart';

final nameLocationProvider = FutureProvider<String>((ref)async{
  final location = await ref.watch(activeLocationProvider.future);

  final places = await Geocoding().placemarkFromCoordinates(
    location.latitude, location.longitude
    );

    if(places.isEmpty) return 'Unknown location';
    final place = places.first;
    final parts = [place.locality, place.country].whereType<String>().where((part)=>part.isNotEmpty);

    return parts.isEmpty ? 'Unknown Location' : parts.join(', ');


});


final timeProvider = StreamProvider<DateTime>((ref)async*{
  yield DateTime.now().toUtc();
  yield* Stream.periodic(
    const Duration(seconds: 1),
    (_)=> DateTime.now().toUtc(),
  );

});