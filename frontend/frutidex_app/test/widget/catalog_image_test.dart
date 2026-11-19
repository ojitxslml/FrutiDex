import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frutidex_app/domain/repositories/catalog_repository.dart';
import 'package:frutidex_app/presentation/widgets/catalog_image.dart';

class _PhotoRepository implements CatalogRepository {
  final images = StreamController<String?>();

  @override
  Stream<String?> watchSpeciesImageUrl(int id) => images.stream;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets('an already visible image redraws when the catalog saves a photo',
      (tester) async {
    final repository = _PhotoRepository();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await repository.images.close();
    });

    await tester.pumpWidget(
      MaterialApp(
        home: RepositoryProvider<CatalogRepository>.value(
          value: repository,
          child: CatalogImage(
            id: 2,
            isSpecies: true,
            initialUrl: 'https://old.example.com/apple.jpg',
            builder: (url) => Text(url ?? ''),
          ),
        ),
      ),
    );
    expect(find.text('https://old.example.com/apple.jpg'), findsOneWidget);

    repository.images.add('https://storage.example.com/apple.jpg');
    await tester.pump();
    expect(find.text('https://storage.example.com/apple.jpg'), findsOneWidget);
    expect(find.text('https://old.example.com/apple.jpg'), findsNothing);
  });
}
