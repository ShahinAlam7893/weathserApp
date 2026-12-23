import 'package:garibook_test_app/core/data/current_model.dart';
import 'package:garibook_test_app/core/network/api_client.dart';

class WeatherRepository {
  final ApiClient _apiClient;

  WeatherRepository({
    required this._apiClient
  });

  Future<CurrentModel> getCurrentWeather({
    required double latitude,
    required double longitude
  }) async{
    return await _apiClient.getCurrentWeather(
     latitude: latitude,
     longitude: longitude,
    );
  }
}
