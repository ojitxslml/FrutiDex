import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frutidex_app/core/constants/country_data.dart';

// Codex (OpenAI) helped verify the bundled flags and unique country codes.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'each selectable country has one code and a readable local flag',
    () async {
      final codes = CountryInfo.supportedCountries
          .map((country) => country.code)
          .toSet();
      expect(codes.length, CountryInfo.supportedCountries.length);
      for (final code in codes) {
        final data = await rootBundle.load(
          'assets/flags/${code.toLowerCase()}.png',
        );
        final codec = await ui.instantiateImageCodec(
          data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
        );
        final frame = await codec.getNextFrame();
        expect(frame.image.width, 128, reason: code);
        expect(frame.image.height, 96, reason: code);
        frame.image.dispose();
        codec.dispose();
      }
    },
  );
}
