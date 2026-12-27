import 'package:dio/dio.dart';
import 'package:garibook_test_app/core/api/api_urls.dart';
import 'package:garibook_test_app/core/data/current_model.dart';
import 'package:garibook_test_app/core/data/saved_location.dart';
import 'package:garibook_test_app/core/data/weekly_weather_model.dart';

class ApiClient {
  final dio = Dio();
  final baseUrl = ApiUrls.baseUrl;

  Future<CurrentModel> getCurrentWeather({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final response = await dio.get(
        // '${baseUrl}forecast?latitude=23.7104&longitude=90.4074&current=temperature_2m,wind_speed_10m&hourly=temperature_2m,relative_humidity_2m,wind_speed_10m',
        '${baseUrl}forecast',
        queryParameters: {
          'latitude': latitude,
          'longitude': longitude,
          'current': 'temperature_2m,wind_speed_10m,is_day',
          'hourly': 'temperature_2m,relative_humidity_2m,wind_speed_10m',
          'timezone': 'auto'
        },
      );

      print("current weather : ${response.data}");
      final Map<String, dynamic> weatherJson = response.data;

      final weather = CurrentModel.fromJson(weatherJson);

      return weather;
    } on DioException catch (e) {
      throw Exception('Weather API Error: ${e.message}');
    }
  }

  Future<WeeklyWeatherModel> getWeeklyForcast({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final response = await dio.get(
        // '${baseUrl}forecast?latitude=23.7104&longitude=90.4074&daily=weather_code,temperature_2m_max,temperature_2m_min&timezone=auto&forecast_days=7',
        // https://api.open-meteo.com/v1/forecast?latitude=52.52&longitude=13.41&hourly=temperature_2m&start_date=2026-12-26&end_date=2027-01-09
        '${baseUrl}forecast',
        queryParameters: {
          'latitude': latitude,
          'longitude': longitude,
          'daily': 'weather_code,temperature_2m_max,temperature_2m_min',
          'timezone': 'auto',
          'forecast_days': '7',
        },
      );
      print("Weekly weather : ${response.data}");
      final Map<String, dynamic> weatherJson = response.data;

      final weeklyWeather = WeeklyWeatherModel.fromJson(weatherJson);

      return weeklyWeather;
    } on DioException catch (e) {
      throw Exception('weekly Weather API Error: ${e.message}');
    }
  }

  Future<WeeklyWeatherModel> getMultipleDayUpdate({
    required double latitude,
    required double longitude,
    required String startDate,
    required String endDate,
  }) async {
    try {
      final response = await dio.get(
        // 'https://api.open-meteo.com/v1/forecast?latitude=52.52&longitude=13.41&daily=weather_code,temperature_2m_max,temperature_2m_min&start_date=2026-12-26&end_date=2027-01-09',
        '${baseUrl}forecast/',
        queryParameters: {
          'latitude': latitude,
          'longitude': longitude,
          'daily': 'weather_code,temperature_2m_max,temperature_2m_min',
          'timezone': 'auto',
          'start_date': startDate,
          'end_date': endDate,
        }
      );

      print("selected date update response: $response");


      final Map<String, dynamic> multipleDayUpdatedJson = response.data;

      final multipleDayUpdated = WeeklyWeatherModel.fromJson(
        multipleDayUpdatedJson,
      );

      return multipleDayUpdated;
    } on DioException catch (e) {
      final data = e.response?.data;
      String errorMessage = 'Failed to fetch weather update';
      if(data is Map && data['reason'] != null){
        errorMessage = data['reason'].toString();
      }else if(e.message != null){
        errorMessage = e.message!;
      }
      throw Exception(errorMessage);
    } catch (e) {
      print("error: $e");
      throw Exception('Multiple day weather update failed: $e');
    }
  }

  Future<List<SavedLocation>> searchLocations(String name) async {
  try {
    final response = await dio.get(
      'https://geocoding-api.open-meteo.com/v1/search',
      queryParameters: {'name': name, 'count': 10},
    );
    print("search api call: $response");
    final results = response.data['results'] as List? ?? [];
    return results
        .map((e) => SavedLocation.fromJson(e as Map<String, dynamic>))
        .toList();
  } on DioException catch (e) {
    throw Exception('Location search error: ${e.message}');
  }
}

}
