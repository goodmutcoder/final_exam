import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/di/injection.dart';

class ThemeNotifier extends StateNotifier<bool> {
  ThemeNotifier() : super(sl<SharedPreferences>().getBool(_key) ?? false);

  static const _key = 'is_dark_mode';

  Future<void> toggle() async {
    state = !state;
    await sl<SharedPreferences>().setBool(_key, state);
  }
}

final themeProvider = StateNotifierProvider<ThemeNotifier, bool>((ref) => ThemeNotifier());
