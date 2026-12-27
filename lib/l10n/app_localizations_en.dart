// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get hourlyUpdate => 'Hourly Update';

  @override
  String get weeklyUpdate => 'Weekly Update';

  @override
  String get exploreWorld => 'Tap to explore World';

  @override
  String get multipleDayForecast => 'Multiple Day Forecast';

  @override
  String get selectDate => 'Please select dates';

  @override
  String get noData => 'No data available';

  @override
  String get dateRange => 'Select date range';

  @override
  String get searchCity => 'Search city';

  @override
  String get location => 'Location';

  @override
  String get dayTime => 'It is day time';

  @override
  String get nightTime => 'It is night time';
}
