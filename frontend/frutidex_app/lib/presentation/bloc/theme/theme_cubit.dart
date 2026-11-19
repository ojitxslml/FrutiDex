import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Codex (OpenAI) helped save and restore the theme preference.
class ThemeCubit extends Cubit<ThemeMode> {
  static const _key = 'theme_mode';
  final SharedPreferences _preferences;

  ThemeCubit(this._preferences)
    : super(
        ThemeMode.values.firstWhere(
          (mode) => mode.name == _preferences.getString(_key),
          orElse: () => ThemeMode.system,
        ),
      );

  Future<void> select(ThemeMode mode) async {
    emit(mode);
    await _preferences.setString(_key, mode.name);
  }
}
