import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class AppConstants {
  AppConstants._();

  static const String appName = 'FrutiDex';
  static const String appVersion = '1.0.0';
  static const String defaultLanguage = 'es';
  static const _configuredApiBaseUrl = String.fromEnvironment('FRUTIDEX_API_URL');

  static String get apiBaseUrl {
    if (_configuredApiBaseUrl.trim().isNotEmpty) {
      return _configuredApiBaseUrl.trim().replaceFirst(RegExp(r'/+$'), '');
    }
    return !kIsWeb && Platform.isAndroid
        ? 'http://10.0.2.2:5274/api'
        : 'http://localhost:5274/api';
  }
}
