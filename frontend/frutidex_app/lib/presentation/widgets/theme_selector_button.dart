import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/language/language_cubit.dart';
import '../bloc/theme/theme_cubit.dart';

// Codex (OpenAI) helped integrate the bilingual theme selector.
class ThemeSelectorButton extends StatelessWidget {
  const ThemeSelectorButton({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = context.watch<ThemeCubit>().state;
    final es = context.watch<LanguageCubit>().state == 'es';
    final dark = Theme.of(context).brightness == Brightness.dark;
    return PopupMenuButton<ThemeMode>(
      tooltip: es ? 'Apariencia' : 'Appearance',
      initialValue: mode,
      icon: Icon(dark ? Icons.dark_mode_outlined : Icons.light_mode_outlined),
      onSelected: context.read<ThemeCubit>().select,
      itemBuilder: (_) => [
        PopupMenuItem(
          value: ThemeMode.system,
          child: Text(es ? 'Sistema' : 'System'),
        ),
        PopupMenuItem(
          value: ThemeMode.light,
          child: Text(es ? 'Claro' : 'Light'),
        ),
        PopupMenuItem(
          value: ThemeMode.dark,
          child: Text(es ? 'Oscuro' : 'Dark'),
        ),
      ],
    );
  }
}
