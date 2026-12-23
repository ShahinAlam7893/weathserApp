import 'package:garibook_test_app/core/data/current_model.dart';
import 'package:garibook_test_app/core/network/api_client.dart';
import 'package:garibook_test_app/modules/home/providers/location_provider.dart';
import 'package:garibook_test_app/modules/home/repo/weather_repository.dart';
import 'package:riverpod/riverpod.dart';

final weatherRepositoryProvider = Provider<WeatherRepository>((ref) {
  final apiClient = ApiClient();

  return WeatherRepository(apiClient: apiClient);
},);


final weatherProvider = FutureProvider<CurrentModel>((ref) async{
  final position = await ref.watch(activeLocationProvider.future);
  final repository = ref.watch(weatherRepositoryProvider);

  return await repository.getCurrentWeather(
    latitude: position.latitude,
    longitude: position.longitude
  );


});