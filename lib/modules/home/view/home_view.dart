import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garibook_test_app/core/data/current_model.dart';
import 'package:garibook_test_app/core/network/api_client.dart';
import 'package:garibook_test_app/modules/home/providers/weather_provider.dart';
import 'package:garibook_test_app/modules/home/providers/weekly_weather_provider.dart';
import 'package:garibook_test_app/modules/home/repo/weather_repository.dart';
import 'package:garibook_test_app/modules/home/widgets/current_weather_card.dart';
import 'package:garibook_test_app/modules/home/widgets/hourly_forcast.dart';
import 'package:garibook_test_app/modules/home/widgets/map_card.dart';
import 'package:garibook_test_app/modules/home/widgets/weekly_forcast.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weather = ref.watch(weatherProvider);
    return Scaffold(
      backgroundColor: Color(0xFF1C1B33),
      // appBar: AppBar(
      //   title: Text("Home page"),
      //   backgroundColor: Color(0xFF1C1B33),
      // ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/home_bg.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: weather.when(
          data: (data) {
            final weeklyWeather = ref.watch(weeklyWeatherProvider);
            return RefreshIndicator(
              onRefresh: () async {
                ref.invalidate(weatherProvider);
                ref.invalidate(weeklyWeatherProvider);
                try {
                  await ref.read(weatherProvider.future);
                  await ref.read(weeklyWeatherProvider.future);
                } catch (_) {}
              },
              child: ListView(
                padding: EdgeInsets.all(20),
                children: [
                  SizedBox(height: 50),
                  Center(
                    child: SafeArea(
                      child: CurrentWeatherCard(currentWeather: data),
                    ),
                  ),
                  SizedBox(height: 24),
                  Container(
                    // color: Colors.white,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Center(
                        child: Text(
                          "Hourly Update",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ),
                  ),
                  HourlyForcast(current: data),
                  SizedBox(height: 24),
                  Container(
                    // color: Colors.white,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Center(
                        child: Text(
                          "Weekly Update",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ),
                  ),
                  weeklyWeather.when(
                    data: (weeklyData) {
                      return WeeklyForcast(weeklyWeather: weeklyData);
                    },
                    error: (error, stackTrace) =>
                        Center(child: Text(error.toString())),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                  ),

                  SizedBox(height: 24,),
                  MapCard(
                    location: LatLng(
                      data.latitude ?? 0.0,
                      data.longitude ?? 0.0,
                    ),
                    title: '',
                  )
                ],
              ),
            );
          },

          error: (error, stackTrace) => Center(child: Text(error.toString())),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
        
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        onPressed: () {
          context.pushNamed('map_screen');
        },
        child: Icon(Icons.pin_drop),
      ),
    );
  }
}
