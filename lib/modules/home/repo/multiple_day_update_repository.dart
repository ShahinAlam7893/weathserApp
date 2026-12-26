import 'package:garibook_test_app/core/data/weekly_weather_model.dart';
import 'package:garibook_test_app/core/network/api_client.dart';

class MultipleDayUpdateRepository {
  final ApiClient _apiClient;
  MultipleDayUpdateRepository({
    required this._apiClient
  });

  Future<WeeklyWeatherModel> getMultipleDayUpdate({
    required double latitude,
    required double longitude,
    required String startDate,
    required String endDate,
  })async{
    return await _apiClient.getMultipleDayUpdate(
      latitude: latitude, 
      longitude: longitude, 
      startDate: startDate, 
      endDate: endDate
      );

  }
}