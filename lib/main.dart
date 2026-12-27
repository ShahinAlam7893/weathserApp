import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garibook_test_app/core/utils/app_theme.dart';
import 'package:garibook_test_app/l10n/app_localizations.dart';
import 'package:garibook_test_app/modules/home/providers/locale_provider.dart';
import 'package:garibook_test_app/modules/home/providers/saved_location_provider.dart';
import 'package:garibook_test_app/modules/home/providers/theme_provider.dart';
import 'package:garibook_test_app/routes/route.dart';
import 'package:shared_preferences/shared_preferences.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentMode = ref.watch(themeModeProvider).themeMode;
    final locale = ref.watch(localeProvider);

    return MaterialApp.router(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: currentMode,
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      routerConfig: router,
    );
  }
}
