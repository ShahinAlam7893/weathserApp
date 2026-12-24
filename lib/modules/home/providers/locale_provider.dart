import 'dart:ui';

import 'package:riverpod/legacy.dart';

final localeProvider = StateProvider<Locale>((ref){
  return const Locale('bn');
});