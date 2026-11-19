import 'dart:convert';
import 'dart:ui' as ui;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frutidex_app/data/database/catalog_seed_data.dart';
import 'package:frutidex_app/data/database/species_plates.dart';

// Codex (OpenAI) helped test the atlas illustrations offline.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('a new species sharing an icon does not inherit an unrelated plate', () {
    expect(speciesPlateAsset('cherry', 'Unknown species'), isNull);
  });
  test('each initial species has a matching, readable offline illustration', () async {
    final catalog = jsonDecode(globalCatalogJsonRaw) as Map<String, dynamic>;
    final species = catalog['species'] as List<dynamic>;
    expect(speciesPlateUrls.length, species.length);
    for (final item in species) {
      final icon = item['iconName'] as String;
      expect(speciesPlateUrls[icon], item['imageUrl'], reason: icon);
      final asset = speciesPlateAsset(icon, item['scientificName'] as String);
      expect(asset, 'assets/species/$icon.webp');
      final data = await rootBundle.load(asset!);
      final codec = await ui.instantiateImageCodec(data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes));
      final frame = await codec.getNextFrame();
      expect(frame.image.width, greaterThanOrEqualTo(512), reason: icon);
      frame.image.dispose();
      codec.dispose();
    }
  });
}
