import 'package:flutter/material.dart';
import 'package:garibook_test_app/core/data/current_model.dart';
import 'package:garibook_test_app/core/utils/app_colors.dart';
import 'package:simple_date_time/simple_date_time.dart';

class HourlyForcast extends StatelessWidget {
  const HourlyForcast({super.key,  required this.current});
  // final Hourly? hours;
  final CurrentModel? current;

  bool isToday(String apiDateString) {
  try {
    final DateTime apiDate = DateTime.parse(apiDateString).toLocal();
    final DateTime now = DateTime.now();
    return apiDate.year == now.year &&
        apiDate.month == now.month &&
        apiDate.day == now.day;
  } catch (e) {
    // Handle invalid date strings safely
    return false;
  }
}

  @override
  Widget build(BuildContext context) {
    final time = current?.hourly?.time ?? [];
    final temp = current?.hourly?.temperature2m ?? [];
    final hourlyUnit = current?.hourlyUnits?.temperature2m;

    final now = DateTime.now();

    final todayTime = <({String time, dynamic temp, bool isCurrent})>[];
    for (int i = 0; i < time.length; i++) {
      final apiTime = DateTime.parse(time[i]).toLocal();
      if (isToday(time[i]) && !apiTime.isBefore(now)) {
        todayTime.add((
          time: time[i],
          temp: i < temp.length ? temp[i] : '--',
          isCurrent: apiTime.hour == now.hour
        ));
      }
    }


    return Card(
      elevation: 3,
      margin: EdgeInsets.all(12),
      child: Column(
        children: [
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, i){
              // final temp = hours?.temperature2m?[i];
              // final time = hours?.time?[i];
              final item = todayTime[i];
              return Container(
                width: 80,
                // padding: EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  // color: Colors.lightBlue,
                  gradient: AppColors.backgroundGradent,
                  border: Border.all(
                    color: Colors.black,
                    width: 1.5
                  )
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        SimpleDateTime.formatStringDateTime(
                          date: item.time,
                          includeTime: true,
                        ),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    Text("${item.temp.toString()}${hourlyUnit.toString()}", style: TextStyle(color: Colors.white))
                  ],
                ),
              );
            }, 
            separatorBuilder: (_, __) => SizedBox(width: 10), 
            itemCount: todayTime.length),
        ],
      ),
    );
  }
}