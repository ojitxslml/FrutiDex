import 'dart:async';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frutidex_app/data/database/app_database.dart';
import 'package:frutidex_app/data/repositories/catalog_repository_impl.dart';

void main() {
  test('running catalog receives saved photo URLs without changing other rows',
      () async {
    final db = AppDatabase(executor: NativeDatabase.memory());
    addTearDown(db.close);
    final time = DateTime.utc(2026);
    const applePhoto = 'https://storage.example.com/apple.jpg';
    const appleVarietyPhoto = 'https://storage.example.com/gala.jpg';
    const cherryPhoto = 'https://storage.example.com/cherry.jpg';
    const previousPhoto = 'https://old.example.com/fruit.jpg';

    for (final species in [
      (1, 'Prunus avium', 'cherry', cherryPhoto),
      (2, 'Malus domestica', 'apple', previousPhoto),
    ]) {
      await db.into(db.speciesTable).insert(SpeciesTableCompanion.insert(
        id: Value(species.$1),
        scientificName: Value(species.$2),
        iconName: Value(species.$3),
        imageUrl: Value(species.$4),
        createdAt: time,
        updatedAt: time,
      ));
      await db.into(db.varietiesTable).insert(VarietiesTableCompanion.insert(
        id: Value(species.$1),
        speciesId: species.$1,
        name: 'Gala',
        imageUrl: Value(species.$4),
        createdAt: time,
        updatedAt: time,
      ));
    }

    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
    addTearDown(dio.close);
    var online = true;
    var photoRemoved = false;
    dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
      if (!online) {
        handler.reject(DioException(
            requestOptions: options, type: DioExceptionType.connectionError));
        return;
      }
      final data = options.path == '/species'
          ? [
              {'id': 100, 'scientificName': 'Prunus avium'},
              {
                'id': 900,
                'scientificName': '  Malus  domestica ',
                'imageUrl': photoRemoved ? null : applePhoto,
              },
            ]
          : [
              {
                'id': 998,
                'speciesId': 900,
                'name': 'Gala',
                'imageUrl': photoRemoved ? null : appleVarietyPhoto,
              },
            ];
      handler.resolve(Response(requestOptions: options, data: data));
    }));

    final repository = CatalogRepositoryImpl(db, api: dio);
    final speciesImages = StreamIterator(repository.watchSpeciesImageUrl(2));
    final varietyImages = StreamIterator(repository.watchVarietyImageUrl(2));
    addTearDown(speciesImages.cancel);
    addTearDown(varietyImages.cancel);
    expect(await speciesImages.moveNext(), isTrue);
    expect(await varietyImages.moveNext(), isTrue);
    expect(speciesImages.current, previousPhoto);
    expect(varietyImages.current, previousPhoto);

    await repository.syncWithBackend();
    expect(await speciesImages.moveNext(), isTrue);
    expect(await varietyImages.moveNext(), isTrue);
    expect(speciesImages.current, applePhoto);
    expect(varietyImages.current, appleVarietyPhoto);
    expect((await repository.getVarietyById(1))?.imageUrl, cherryPhoto);

    online = false;
    await repository.syncWithBackend();
    expect((await repository.getVarietyById(2))?.imageUrl, appleVarietyPhoto);

    online = true;
    photoRemoved = true;
    await repository.syncWithBackend();
    expect(await speciesImages.moveNext(), isTrue);
    expect(await varietyImages.moveNext(), isTrue);
    expect(speciesImages.current, isNull);
    expect(varietyImages.current, isNull);
    expect((await repository.getVarietyById(1))?.imageUrl, cherryPhoto);
  });
}
