
import 'package:garibook_test_app/core/data/weekly_weather_model.dart';
import 'package:garibook_test_app/core/network/api_client.dart';

class WeeklyWeatherRepository {
  final ApiClient _apiClient;

  WeeklyWeatherRepository({
    required this._apiClient
  });


  Future<WeeklyWeatherModel> getWeeklyForcast({
    required double latitude,
    required double longitude
  })async{
    return await _apiClient.getWeeklyForcast(
      latitude: latitude, 
      longitude: longitude
      );
  }
}