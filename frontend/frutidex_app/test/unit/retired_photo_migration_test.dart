import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:frutidex_app/data/database/species_plates.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frutidex_app/data/database/app_database.dart';

class _PreviousDatabase extends AppDatabase {
  _PreviousDatabase(File file) : super(executor: NativeDatabase(file));

  @override
  int get schemaVersion => 3;
}

void main() {
  test('offline upgrade clears retired photos and preserves custom ones',
      () async {
    final directory = await Directory.systemTemp.createTemp('frutidex-test-');
    addTearDown(() => directory.delete(recursive: true));
    final file = File('${directory.path}/catalog.sqlite');
    final previous = _PreviousDatabase(file);
    final now = DateTime(2026);
    const retired = 'https://images.unsplash.com/'
        'photo-1559181567-c3190ca9959b?auto=format&fit=crop&w=600&q=80';
    const userPhoto = 'https://example.com/my-photo.jpg';

    try {
      final cherryId = await previous.into(previous.speciesTable).insert(
            SpeciesTableCompanion.insert(
              iconName: const Value('cherry'),
              imageUrl: const Value(retired),
              createdAt: now,
              updatedAt: now,
            ),
          );
      await previous.into(previous.speciesTable).insert(SpeciesTableCompanion.insert(
        iconName: const Value('apple'), imageUrl: const Value(userPhoto), createdAt: now, updatedAt: now,
      ));
      for (final (name, url) in [('Brooks', retired), ('Santina', userPhoto)]) {
        await previous.into(previous.varietiesTable).insert(
              VarietiesTableCompanion.insert(
                name: name,
                imageUrl: Value(url),
                speciesId: cherryId,
                createdAt: now,
                updatedAt: now,
              ),
            );
      }
    } finally {
      await previous.close();
    }

    final upgraded = AppDatabase(executor: NativeDatabase(file));
    addTearDown(upgraded.close);
    final species = await upgraded.select(upgraded.speciesTable).get();
    expect(species.singleWhere((s) => s.iconName == 'cherry').imageUrl, speciesPlateUrls['cherry']);
    expect(species.singleWhere((s) => s.iconName == 'apple').imageUrl, userPhoto);
    final varieties = await upgraded.select(upgraded.varietiesTable).get();
    expect(varieties.singleWhere((item) => item.name == 'Brooks').imageUrl,
        isNull);
    expect(varieties.singleWhere((item) => item.name == 'Santina').imageUrl,
        userPhoto);
  });
}
