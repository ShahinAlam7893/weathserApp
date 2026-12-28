import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garibook_test_app/core/data/current_model.dart';
import 'package:garibook_test_app/core/utils/app_theme.dart';
import 'package:garibook_test_app/l10n/app_localizations.dart';
import 'package:garibook_test_app/modules/home/providers/heading_part_provider.dart';
import 'package:garibook_test_app/modules/home/providers/locale_provider.dart';
import 'package:garibook_test_app/modules/home/providers/location_provider.dart';
import 'package:garibook_test_app/modules/home/providers/weekly_weather_provider.dart';
import 'package:intl/intl.dart';

class CurrentWeatherCard extends ConsumerWidget {
  final CurrentModel currentWeather;
  const new({
    super.key, 
    required this.currentWeather,
    });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final longCode = ref.watch(localeProvider).languageCode;
    final locationName = ref.watch(nameLocationProvider);
    final time = DateTime.tryParse(
          ref.watch(timeProvider).value?.toString() ?? '',
        ) ??
        DateTime.now();
    final daily = ref.watch(weeklyWeatherProvider).value?.daily;

    final currentTime = time.add(
      Duration(seconds: currentWeather.utcOffsetSeconds ?? 0)
    );
    String locale = Localizations.localeOf(context).languageCode;
    final l10n = AppLocalizations.of(context)!;
    final todayHighTemp = daily?.temperature2mMax?.firstOrNull;
    final todayLowTemp = daily?.temperature2mMin?.firstOrNull;
    final tempUnit = currentWeather.currentUnits?.temperature2m;
    final windUnit = currentWeather.currentUnits?.windSpeed10m;
    final isDay = currentWeather.current?.isDay;

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Text(
            locationName.when(
              data: (name) => name,
              loading: () => '...',
              error: (_, _) => '---',
            ),
            textAlign: TextAlign.center,
            
          ),
          if(isDay == 1)
             Text(l10n.dayTime)
          else
             Text(l10n.nightTime),
          
          
          const SizedBox(height: 4),
          Text(DateFormat('d MMMM yyyy', locale).format(currentTime),),
          Text(DateFormat.EEEE(locale).format(currentTime)),
          Text(DateFormat('h:mm a', locale).format(currentTime),),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               Icon(Icons.cloud, color: context.color.primary, size: 40),
              const SizedBox(width: 8),
              
              Text('${currentWeather.current?.temperature2m ?? '--'}$tempUnit',style: TextStyle(fontSize: 20, color: context.color.primary)),
            ],
          ),
          Text('H: ${todayHighTemp ?? '--'}$tempUnit   L: ${todayLowTemp ?? '--'}$tempUnit',),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               Icon(Icons.air, color: context.color.primary, size: 32),
              const SizedBox(width: 8),
              Text('${currentWeather.current?.windSpeed10m ?? '--'} $windUnit', style: TextStyle(fontSize: 20, color: context.color.primary),),
            ],
          ),
        ],
      ),
    );
  }
}