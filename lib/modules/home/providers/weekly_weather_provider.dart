
import 'package:garibook_test_app/core/data/weekly_weather_model.dart';
import 'package:garibook_test_app/core/network/api_client.dart';

import 'package:garibook_test_app/modules/home/providers/location_provider.dart';
import 'package:garibook_test_app/modules/home/repo/weekly_weather_repository.dart';
import 'package:riverpod/riverpod.dart';

final weeklyWeatherRepositoryProvider = Provider((ref){
  final apiClient = ApiClient();


  return WeeklyWeatherRepository(apiClient: apiClient);

});


final weeklyWeatherProvider = FutureProvider<WeeklyWeatherModel>((ref)async{
  final position = await ref.watch(activeLocationProvider.future);
  final repository = ref.watch(weeklyWeatherRepositoryProvider);

  return await repository.getWeeklyForcast(
    latitude: position.latitude,
    longitude: position.longitude
  );
  

});