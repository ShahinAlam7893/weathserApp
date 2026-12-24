import 'package:flutter/material.dart';
import 'package:garibook_test_app/core/data/weekly_weather_model.dart';
import 'package:garibook_test_app/core/utils/app_colors.dart';
import 'package:garibook_test_app/core/utils/app_theme.dart';
import 'package:intl/intl.dart';

class WeeklyForcast extends StatelessWidget {
  const WeeklyForcast({super.key, required this.weeklyWeather});
  // final Hourly? hours;
  final WeeklyWeatherModel? weeklyWeather;

  @override
  Widget build(BuildContext context) {
    final daily =weeklyWeather?.daily;
    final dates = daily?.time ?? [];
    final tempMaxs = daily?.temperature2mMax ?? [];
    final tempMins = daily?.temperature2mMin ?? [];
    final locale = Localizations.localeOf(context).languageCode;
    return Card(
      elevation: 3,
      margin: const EdgeInsets.all(12),
      color: context.color.surface,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, i) {
                final date = DateFormat('EEE', locale).format(DateTime.parse(dates[i]));
                final tempMax = tempMaxs[i];
                final tempMin = tempMins[i];
                return Container(
                  width: 80,
                  // padding: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    // color: context.color.surface,
                    //  gradient: AppColors.backgroundGradent,
                    // border: Border.all(color: Colors.black, width: 1.5),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          date, style: TextStyle(color: context.color.primary),
                        ),
                      ),
            
                      Text(
                        'H: ${tempMax.toStringAsFixed(1)}°C',
                        style: TextStyle(color: context.color.primary)
                      ),
            
                      Text(
                        'L: ${tempMin.toStringAsFixed(1)}°C',
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (_, __) => SizedBox(width: 10),
              itemCount: dates.length,
            ),
          ],
        ),
      ),
    );
  }
}
