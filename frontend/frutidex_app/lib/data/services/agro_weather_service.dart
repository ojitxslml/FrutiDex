import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class AgroWeatherData {
  final double temperature;
  final int humidity;
  final int weatherCode;
  final double? windSpeed;
  final DateTime timestamp;

  const AgroWeatherData({
    required this.temperature,
    required this.humidity,
    required this.weatherCode,
    this.windSpeed,
    required this.timestamp,
  });

  String getConditionDescription(String lang) {
    final isEs = lang == 'es';
    switch (weatherCode) {
      case 0:
        return isEs ? 'Despejado / Soleado' : 'Clear Sky / Sunny';
      case 1:
      case 2:
        return isEs ? 'Parcialmente Nublado' : 'Partly Cloudy';
      case 3:
        return isEs ? 'Nublado' : 'Overcast';
      case 45:
      case 48:
        return isEs ? 'Niebla en el valle' : 'Valley Fog';
      case 51:
      case 53:
      case 55:
        return isEs ? 'Llovizna ligera' : 'Light Drizzle';
      case 61:
      case 63:
      case 65:
        return isEs ? 'Lluvia' : 'Rain';
      case 71:
      case 73:
      case 75:
        return isEs ? 'Nieve en cordillera' : 'Snow';
      case 80:
      case 81:
      case 82:
        return isEs ? 'Chubascos aislados' : 'Showers';
      default:
        return isEs ? 'Condición estable' : 'Fair Weather';
    }
  }

  IconData get weatherIcon {
    switch (weatherCode) {
      case 0:
        return Icons.wb_sunny;
      case 1:
      case 2:
        return Icons.wb_cloudy;
      case 3:
        return Icons.cloud;
      case 45:
      case 48:
        return Icons.foggy;
      case 51:
      case 53:
      case 55:
      case 61:
      case 63:
      case 65:
      case 80:
      case 81:
      case 82:
        return Icons.water_drop;
      default:
        return Icons.wb_sunny;
    }
  }

  Color get weatherColor {
    switch (weatherCode) {
      case 0:
        return const Color(0xFFF57C00); // Naranja cálido
      case 1:
      case 2:
        return const Color(0xFF1976D2); // Azul cielo
      case 3:
      case 45:
      case 48:
        return const Color(0xFF607D8B); // Gris azulado
      default:
        return const Color(0xFF0288D1); // Celeste lluvia
    }
  }

  String getAgronomicAdvice(String lang) {
    final isEs = lang == 'es';
    if (temperature >= 20 && temperature <= 28 && humidity < 70) {
      return isEs
          ? 'Clima ideal para acumulación de sólidos solubles (°Brix) y coloración.'
          : 'Ideal conditions for soluble solids accumulation (°Brix) and color development.';
    } else if (temperature > 30) {
      return isEs
          ? 'Estrés térmico moderado: monitorear riego para evitar deshidratación en campo.'
          : 'Moderate heat stress: monitor orchard irrigation to prevent fruit dehydration.';
    } else if (temperature < 10) {
      return isEs
          ? 'Temperaturas bajas: maduración lenta, óptima para firmeza de pulpa.'
          : 'Cool temperatures: slow ripening, optimal for pulp firmness.';
    } else {
      return isEs
          ? 'Condición fenológica favorable para el desarrollo de la cosecha.'
          : 'Favorable phenological conditions for harvest progression.';
    }
  }
}

class AgroWeatherService {
  static final AgroWeatherService _instance = AgroWeatherService._internal();
  factory AgroWeatherService() => _instance;
  AgroWeatherService._internal();

  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 4),
    receiveTimeout: const Duration(seconds: 4),
  ));

  final Map<String, (AgroWeatherData, DateTime)> _cache = {};

  Future<AgroWeatherData?> getWeatherData(double lat, double lon) async {
    final cacheKey = '${lat.toStringAsFixed(2)}_${lon.toStringAsFixed(2)}';
    final now = DateTime.now();

    // Cache durante 20 minutos
    if (_cache.containsKey(cacheKey)) {
      final (cachedData, cachedTime) = _cache[cacheKey]!;
      if (now.difference(cachedTime).inMinutes < 20) {
        return cachedData;
      }
    }

    try {
      final response = await _dio.get(
        'https://api.open-meteo.com/v1/forecast',
        queryParameters: {
          'latitude': lat,
          'longitude': lon,
          'current': 'temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m',
          'timezone': 'auto',
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final current = response.data['current'] as Map<String, dynamic>?;
        if (current != null) {
          final data = AgroWeatherData(
            temperature: (current['temperature_2m'] as num).toDouble(),
            humidity: (current['relative_humidity_2m'] as num).toInt(),
            weatherCode: (current['weather_code'] as num).toInt(),
            windSpeed: (current['wind_speed_10m'] as num?)?.toDouble(),
            timestamp: now,
          );
          _cache[cacheKey] = (data, now);
          return data;
        }
      }
    } catch (_) {
      // Si falla o no hay conexión, retornar dato en caché si existe o null
      if (_cache.containsKey(cacheKey)) {
        return _cache[cacheKey]!.$1;
      }
    }
    return null;
  }
}

