import 'package:dio/dio.dart';
import 'package:garibook_test_app/core/api/api_urls.dart';
import 'package:garibook_test_app/core/data/current_model.dart';
import 'package:garibook_test_app/core/data/weekly_weather_model.dart';
import 'package:garibook_test_app/modules/home/widgets/weekly_forcast.dart';


class ApiClient {
  final dio = Dio();
  final baseUrl = ApiUrls.baseUrl;

  Future<CurrentModel> getCurrentWeather({
    required double latitude,
    required double longitude
  }) async {
    try {
      final response = await dio.get(
        // '${baseUrl}forecast?latitude=23.7104&longitude=90.4074&current=temperature_2m,wind_speed_10m&hourly=temperature_2m,relative_humidity_2m,wind_speed_10m',
        '${baseUrl}forecast',
              queryParameters:{
        'latitude': latitude,
        'longitude': longitude,
        'current': 'temperature_2m,wind_speed_10m',
        'hourly': 'temperature_2m,relative_humidity_2m,wind_speed_10m'


      }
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
    required double longitude
  }) async {
    try {
      final response = await dio.get(
        // '${baseUrl}forecast?latitude=23.7104&longitude=90.4074&daily=weather_code,temperature_2m_max,temperature_2m_min&timezone=auto&forecast_days=7',
        '${baseUrl}forecast',
              queryParameters:{
        'latitude': latitude,
        'longitude': longitude,
        'daily': 'weather_code,temperature_2m_max,temperature_2m_min',
        'timezone': 'auto',
        'forecast_days': '7',



      }
      );
      print("Weekly weather : ${response.data}");
      final Map<String, dynamic> weatherJson = response.data;

      final weeklyWeather = WeeklyWeatherModel.fromJson(weatherJson);

      return weeklyWeather;

    } on DioException catch (e) {
      throw Exception('weekly Weather API Error: ${e.message}');
    }
  }


}


