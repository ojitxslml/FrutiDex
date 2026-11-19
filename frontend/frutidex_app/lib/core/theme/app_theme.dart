import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const ink = Color(0xFF15241F);
  static const lime = Color(0xFFD4FA83);
  static const Color primary = Color(0xFF14633D);
  static const Color primaryDark = Color(0xFF0C472F);
  static const Color primaryLight = Color(0xFF66BB6A);

  static const Color accent = Color(0xFF973469);
  static const Color accentLight = Color(0xFFFFCA28);

  static const Color background = Color(0xFFF5F7F5);
  static const Color surface = Colors.white;
  static const Color surfaceVariant = Color(0xFFE9EFEA);

  static const Color textPrimary = Color(0xFF16251F);
  static const Color textSecondary = Color(0xFF52635A);
  static const Color textOnPrimary = Colors.white;

  static const Color cherry = Color(0xFF5C061C);
  static const Color apple = Color(0xFFDE3831);
  static const Color grape = Color(0xFFA32842);
  static const Color blueberry = Color(0xFF2B3A67);
  static const Color avocado = Color(0xFF384E29);
  static const Color peach = Color(0xFFE57373);
  static const Color pear = Color(0xFF7CB342);
  static const Color plum = Color(0xFF4A154B);
  static const Color apricot = Color(0xFFFB8C00);
  static const Color orange = Color(0xFFEF6C00);
  static const Color lemon = Color(0xFFF9A825);
  static const Color mandarin = Color(0xFFFF9800);
  static const Color mango = Color(0xFFFFA000);
  static const Color strawberry = Color(0xFFC2185B);
  static const Color banana = Color(0xFFFBC02D);
  static const Color pineapple = Color(0xFFE65100);
  static const Color fig = Color(0xFF6A1B9A);
  static const Color olive = Color(0xFF558B2F);
  static const Color almond = Color(0xFF8D6E63);
  static const Color grapefruit = Color(0xFFF06292);
  static const Color kiwi = Color(0xFF758A2B);
  static const Color raspberry = Color(0xFFC2185B);
  static const Color pomegranate = Color(0xFFA81C2B);
  static const Color walnut = Color(0xFF6D4C41);

  static const Color divider = Color(0xFFD8E1DB);
  static const Color error = Color(0xFFB00020);
  static const Color success = Color(0xFF14633D);
}

class AppTheme {
  AppTheme._();

  // Codex (OpenAI) helped define the light and dark color palettes.
  static final lightTheme = _build(Brightness.light);
  static final darkTheme = _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final baseTextTheme = ThemeData(brightness: brightness).textTheme;
    final background = dark ? const Color(0xFF101713) : AppColors.background;
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: brightness,
      primary: dark ? const Color(0xFFA4D9B0) : AppColors.primary,
      onPrimary: dark ? const Color(0xFF13271B) : Colors.white,
      secondary: dark ? const Color(0xFFF5ACD3) : AppColors.accent,
      surface: dark ? const Color(0xFF1C2A23) : AppColors.surface,
      surfaceContainerHighest: dark
          ? const Color(0xFF293B31)
          : AppColors.surfaceVariant,
      onSurface: dark ? const Color(0xFFE8F2EB) : AppColors.textPrimary,
      onSurfaceVariant: dark
          ? const Color(0xFFB3C8BB)
          : AppColors.textSecondary,
      outlineVariant: dark ? const Color(0xFF52685B) : AppColors.divider,
      error: dark ? const Color(0xFFFFB4AB) : AppColors.error,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      textTheme: baseTextTheme.copyWith(
        headlineLarge: baseTextTheme.headlineLarge?.copyWith(
          fontSize: 28,
          fontWeight: FontWeight.w800,
          color: scheme.onSurface,
          letterSpacing: -0.5,
        ),
        headlineMedium: baseTextTheme.headlineMedium?.copyWith(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: scheme.onSurface,
          letterSpacing: -0.3,
        ),
        titleLarge: baseTextTheme.titleLarge?.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: scheme.onSurface,
        ),
        titleMedium: baseTextTheme.titleMedium?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: scheme.onSurface,
        ),
        bodyLarge: baseTextTheme.bodyLarge?.copyWith(
          fontSize: 16,
          color: scheme.onSurface,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          fontSize: 14,
          color: scheme.onSurfaceVariant,
        ),
        labelLarge: baseTextTheme.labelLarge?.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: scheme.onSurface,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 22,
          letterSpacing: -.8,
          fontWeight: FontWeight.w800,
          color: scheme.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.secondary,
        foregroundColor: scheme.onSecondary,
        elevation: 4,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: TextStyle(
          color: scheme.onSurfaceVariant,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 63,
        backgroundColor: dark ? scheme.surfaceContainerHighest : AppColors.ink,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        indicatorColor: AppColors.lime,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 21,
            color: states.contains(WidgetState.selected)
                ? AppColors.ink
                : Colors.white70,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: states.contains(WidgetState.selected)
                ? Colors.white
                : Colors.white70,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 0.5,
        space: 0.5,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}

extension AppColorScheme on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
}
