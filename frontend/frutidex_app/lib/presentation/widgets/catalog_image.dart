import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/catalog_repository.dart';

// Codex (OpenAI) helped refresh photos when the catalog changes.
class CatalogImage extends StatefulWidget {
  final int id;
  final bool isSpecies;
  final String? initialUrl;
  final Widget Function(String?) builder;

  const CatalogImage({
    super.key,
    required this.id,
    this.isSpecies = false,
    this.initialUrl,
    required this.builder,
  });

  @override
  State<CatalogImage> createState() => _CatalogImageState();
}

class _CatalogImageState extends State<CatalogImage> {
  late Stream<String?> _photos;

  @override
  void initState() {
    super.initState();
    _watchPhoto();
  }

  @override
  void didUpdateWidget(CatalogImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.id != widget.id || oldWidget.isSpecies != widget.isSpecies) {
      _watchPhoto();
    }
  }

  // Actualiza la imagen al cambiar la ficha.
  void _watchPhoto() {
    final repository = context.read<CatalogRepository>();
    _photos = widget.isSpecies
        ? repository.watchSpeciesImageUrl(widget.id)
        : repository.watchVarietyImageUrl(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String?>(
      key: ValueKey((widget.isSpecies, widget.id)),
      stream: _photos,
      initialData: widget.initialUrl,
      builder: (context, snapshot) => widget.builder(snapshot.data),
    );
  }
}
