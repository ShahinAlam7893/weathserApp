import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garibook_test_app/core/utils/app_theme.dart';
import 'package:garibook_test_app/l10n/app_localizations.dart';
import 'package:garibook_test_app/modules/home/providers/multiple_day_update_provider.dart';
import 'package:garibook_test_app/modules/home/widgets/weekly_forcast.dart';
import 'package:intl/intl.dart';

class MultipleDayUpdateCard extends ConsumerWidget {
  const MultipleDayUpdateCard({super.key});

  Future<void> _pickDateRange(BuildContext context, WidgetRef ref) async {
    final currentRange = ref.read(selectedDateProvider);
    final now = DateTime.now();

    final picked = await showDateRangePicker(
      context: context,
      firstDate: now.subtract( Duration(days: 90)),
      lastDate: now.subtract(Duration(days: 15)),
      initialDateRange: currentRange,
    );

    if (picked != null) {
      ref.read(selectedDateProvider.notifier).setDateRange(picked);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(selectedDateProvider);
    final weatherData = ref.watch(multipleDayUpdateProvider);
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).countryCode;

    return Card(
      elevation: 3,
      margin: const EdgeInsets.all(12),
      color: context.color.surface,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.multipleDayForecast,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: context.color.primary,
                  ),
                ),
                IconButton(
                  onPressed: () => _pickDateRange(context, ref),
                  icon: const Icon(Icons.calendar_month),
                ),
              ],
            ),

            Row(
              children: [
                Expanded(
                  child: Text(
                    selectedDate == null
                        ? l10n.dateRange
                        : '${DateFormat('dd MMM yyyy', locale).format(selectedDate.start)}'
                              ' - ${DateFormat('dd MMM yyyy', locale).format(selectedDate.end)}',
                    style: TextStyle(color: context.color.primary),
                  ),
                ),
                if (selectedDate != null)
                  IconButton(
                    onPressed: () {
                      ref.read(selectedDateProvider.notifier).clear();
                    },
                    icon: const Icon(Icons.clear),
                  ),
              ],
            ),

            const Divider(),

            if (selectedDate == null)
              Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(l10n.selectDate),
                ),
              )
            else
              weatherData.when(
                data: (data) {
                  if (data == null || data.daily == null) {
                    return Center(child: Text(l10n.noData));
                  }

                  return WeeklyForcast(weeklyWeather: data);
                },
                loading: () => const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: CircularProgressIndicator(),
                  ),
                ),
                error: (error, stackTrace) {
                  final message = error.toString().replaceFirst(
                    'Exception: ',
                    '',
                  );

                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        message,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: context.color.error),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
