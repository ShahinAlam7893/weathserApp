import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ThemePreference {
  system,
  light,
  dark,
  weather,
}

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeModeNotifierState>(
  ThemeModeNotifier.new,
);

class ThemeModeNotifierState {
  final ThemePreference preference;
  final int? isDay;

  const ThemeModeNotifierState({
    this.preference = ThemePreference.weather,
    this.isDay,
  });

  ThemeMode get themeMode {
    switch (preference) {
      case ThemePreference.system:
        return ThemeMode.system;

      case ThemePreference.light:
        return ThemeMode.light;

      case ThemePreference.dark:
        return ThemeMode.dark;

      case ThemePreference.weather:
        if (isDay == null) return ThemeMode.system;

        return isDay == 1
            ? ThemeMode.light
            : ThemeMode.dark;
    }
  }
}

class ThemeModeNotifier extends Notifier<ThemeModeNotifierState> {
  @override
  ThemeModeNotifierState build() {
    return const ThemeModeNotifierState();
  }

  void updateWeather(int? isDay) {
    if (isDay == null) return;

    state = ThemeModeNotifierState(
      preference: state.preference,
      isDay: isDay,
    );
  }

  void setPreference(ThemePreference preference) {
    state = ThemeModeNotifierState(
      preference: preference,
      isDay: state.isDay,
    );
  }

  void toggleTheme() {
    final currentMode = state.themeMode;

    print("is dark form provider: $currentMode");

    setPreference(
      currentMode == ThemeMode.dark
          ? ThemePreference.light
          : ThemePreference.dark,
    );
  }
}