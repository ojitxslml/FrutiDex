import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frutidex_app/presentation/bloc/theme/theme_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Codex (OpenAI) helped test the saved theme preference.
void main() {
  test('starts with the system theme and restores the saved choice', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final first = ThemeCubit(preferences);
    expect(first.state, ThemeMode.system);
    await first.select(ThemeMode.dark);
    await first.close();

    final reopened = ThemeCubit(preferences);
    expect(reopened.state, ThemeMode.dark);
    await reopened.select(ThemeMode.light);
    expect(preferences.getString('theme_mode'), 'light');
    await reopened.select(ThemeMode.system);
    expect(preferences.getString('theme_mode'), 'system');
    await reopened.close();
  });
}
