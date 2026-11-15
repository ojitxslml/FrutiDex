import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

/// Constantes de la aplicación FrutiDex
class AppConstants {
  AppConstants._();

  static const String appName = 'FrutiDex';
  static const String appVersion = '1.0.0';
  static const String defaultLanguage = 'es';

  // Backend API dinámico según plataforma
  static String get apiBaseUrl {
    if (!kIsWeb && Platform.isAndroid) {
      return 'http://10.0.2.2:5274/api';
    }
    return 'http://localhost:5274/api';
  }
}

