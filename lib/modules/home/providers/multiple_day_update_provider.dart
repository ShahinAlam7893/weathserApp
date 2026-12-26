import 'package:flutter/material.dart';
import 'package:garibook_test_app/core/data/weekly_weather_model.dart';
import 'package:garibook_test_app/core/network/api_client.dart';
import 'package:garibook_test_app/modules/home/providers/location_provider.dart';
import 'package:garibook_test_app/modules/home/repo/multiple_day_update_repository.dart';
import 'package:riverpod/riverpod.dart';

class SelectedDateNotifier extends Notifier<DateTimeRange?>{
  @override
  DateTimeRange? build() {
    return null;
  }

  void setDateRange(DateTimeRange? newRange){
    state =newRange;
  }

  void setStartDate(DateTime start){
    final currentEnd = state?.end;
    if(currentEnd == null || currentEnd.isBefore(start)){
      state = DateTimeRange(start: start, end: start);
    }else{
      state  = DateTimeRange(start: start, end: currentEnd);
    }
  }

  void setEndDate(DateTime end){
    final currentstart = state?.start;
    if(currentstart == null || currentstart.isAfter(end)){
      state = DateTimeRange(start: end, end: end);
    }else{
      state = DateTimeRange(start: currentstart, end: end);
    }
  }
  void clear(){
    state = null;
  }
}

final selectedDateProvider = NotifierProvider<SelectedDateNotifier, DateTimeRange?>(SelectedDateNotifier.new);

final multipleDayRepositoryProvider = Provider((ref){
  final _apiClient = ApiClient();
  return MultipleDayUpdateRepository(apiClient: _apiClient);
});

final multipleDayUpdateProvider = FutureProvider<WeeklyWeatherModel?>((ref)async{
  final position = await ref.watch(activeLocationProvider.future);
  final selectedDate = ref.watch(selectedDateProvider);
  final repository = ref.watch(multipleDayRepositoryProvider);

  if(selectedDate == null){
    return null;
  }

String formatDate(DateTime date) {
  return '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
  return repository.getMultipleDayUpdate(
    latitude: position.latitude, 
    longitude: position.longitude, 
    startDate: formatDate(selectedDate.start), 
    endDate: formatDate(selectedDate.end)
    );

});



