import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garibook_test_app/core/data/current_model.dart';
import 'package:garibook_test_app/core/utils/app_theme.dart';
import 'package:garibook_test_app/l10n/app_localizations.dart';
import 'package:garibook_test_app/modules/home/providers/locale_provider.dart';
import 'package:garibook_test_app/modules/home/providers/theme_provider.dart';
import 'package:garibook_test_app/modules/home/providers/weather_provider.dart';
import 'package:garibook_test_app/modules/home/providers/weekly_weather_provider.dart';
import 'package:garibook_test_app/modules/home/widgets/current_weather_card.dart';
import 'package:garibook_test_app/modules/home/widgets/hourly_forcast.dart';
import 'package:garibook_test_app/modules/home/widgets/map_card.dart';
import 'package:garibook_test_app/modules/home/widgets/no_internet_banner.dart';
import 'package:garibook_test_app/modules/home/widgets/weekly_forcast.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  Widget _sectionHeader(BuildContext context, String title, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: context.color.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(width: 10),
          Text(
            title,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: context.color.onPrimary,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weather = ref.watch(weatherProvider);
    final l10n = AppLocalizations.of(context)!;
    final themeMode = ref.watch(themeModeProvider);
    final isDark =
      themeMode == ThemeMode.dark ||
      (themeMode == ThemeMode.system &&
        MediaQuery.platformBrightnessOf(context) == Brightness.dark);
        

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Text(
              ref.watch(localeProvider).languageCode.toUpperCase(),
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
            tooltip: 'Switch Language',
            onPressed: () {
              final currentLocale = ref.read(localeProvider);

              final newLocale = currentLocale.languageCode == 'en'
                  ? const Locale('bn')
                  : const Locale('en');

              ref.read(localeProvider.notifier).state = newLocale;
            },
          ),
          IconButton(
            onPressed: () {
              print("theme button pressed");
              ref.read(themeModeProvider.notifier).toggleTheme();
            },
            icon: Icon(
              isDark ? Icons.sunny : Icons.nightlight,
              color: context.color.primary,
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          const NoInternetBanner(),
          Expanded(
            // width: double.infinity,
            // height: double.infinity,
            child: weather.when(
              data: (data) {
                final weeklyWeather = ref.watch(weeklyWeatherProvider);
          
                return RefreshIndicator(
                  color: context.color.secondary,
                  backgroundColor: context.color.surface,
                  onRefresh: () async {
                    ref.invalidate(weatherProvider);
                    ref.invalidate(weeklyWeatherProvider);
          
                    try {
                      await ref.read(weatherProvider.future);
                      await ref.read(weeklyWeatherProvider.future);
                    } catch (_) {}
                  },
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
          
                      Center(
                        child: SafeArea(
                          child: CurrentWeatherCard(currentWeather: data),
                        ),
                      ),
          
                      const SizedBox(height: 28),
          
                      // Hourly Forecast
                      _sectionHeader(
                        context,
                        l10n.hourlyUpdate,
                        Icons.access_time_rounded,
                      ),
          
                      const SizedBox(height: 12),
          
                      HourlyForcast(current: data),
          
                      const SizedBox(height: 28),
          
                      // Weekly Forecast
                      _sectionHeader(
                        context,
                        l10n.weeklyUpdate,
                        Icons.calendar_month_rounded,
                      ),
          
                      const SizedBox(height: 12),
          
                      weeklyWeather.when(
                        data: (weeklyData) {
                          return WeeklyForcast(weeklyWeather: weeklyData);
                        },
                        error: (error, stackTrace) {
                          return Center(
                            child: Text(
                              error.toString(),
                              style: TextStyle(color: context.color.error),
                            ),
                          );
                        },
                        loading: () {
                          return Center(
                            child: CircularProgressIndicator(
                              color: context.color.secondary,
                            ),
                          );
                        },
                      ),
          
                      const SizedBox(height: 28),
          
                      // Map
                      MapCard(
                        location: LatLng(
                          data.latitude ?? 0.0,
                          data.longitude ?? 0.0,
                        ),
                        title: '',
                      ),
          
                      const SizedBox(height: 20),
                    ],
                  ),
                );
              },
              error: (error, stackTrace) {
                return Center(
                  child: Text(
                    error.toString(),
                    style: TextStyle(color: context.color.error),
                  ),
                );
              },
              loading: () {
                return Center(
                  child: CircularProgressIndicator(color: context.color.secondary),
                );
              },
            ),
          ),
        ],
      ),

      // floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: context.color.secondary,
      //   foregroundColor: context.color.onSecondary,
      //   elevation: 4,
      //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      //   onPressed: () {
      //     context.pushNamed('map_screen');
      //   },
      //   child: const Icon(Icons.pin_drop_rounded),
      // ),
    );
  }
}
