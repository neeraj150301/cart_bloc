import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  static const String _boxName = 'themeBox';
  static const String _key = 'isDarkMode';

  ThemeCubit() : super(ThemeMode.system) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final box = await Hive.openBox(_boxName);
    final isDark = box.get(_key);
    if (isDark != null) {
      emit(isDark ? ThemeMode.dark : ThemeMode.light);
    }
  }

  Future<void> toggleTheme() async {
    final box = await Hive.openBox(_boxName);
    final newMode = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await box.put(_key, newMode == ThemeMode.dark);
    emit(newMode);
  }
}
