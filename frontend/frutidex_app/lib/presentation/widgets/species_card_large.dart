import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/database/species_plates.dart';
import '../../../domain/models/species_model.dart';
import '../bloc/language/language_cubit.dart';
import 'catalog_image.dart';

// La ayuda empleada en el diseño se detalla en el README.
// Codex (OpenAI) helped design the illustrated species cards.
class SpeciesCardLarge extends StatelessWidget {
  final SpeciesModel species;
  final bool featured;
  final VoidCallback onTap;

  const SpeciesCardLarge({
    super.key,
    required this.species,
    required this.onTap,
    this.featured = false,
  });

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageCubit>().state;
    final count = AppStrings.varietiesCount(lang, species.varietiesCount);
    final tone = switch (species.iconName) {
      'apple' ||
      'strawberry' ||
      'raspberry' ||
      'pomegranate' => const Color(0xFFFFE4E0),
      'grape' || 'plum' || 'blueberry' || 'fig' => const Color(0xFFE8E3FF),
      'avocado' || 'pear' || 'kiwi' || 'olive' => const Color(0xFFDCF2CD),
      _ => const Color(0xFFFFEBCB),
    };
    final label = [
      species.commonName,
      ?species.scientificName,
      count,
    ].join(', ');
    return Semantics(
      button: true,
      label: label,
      onTap: onTap,
      child: ExcludeSemantics(
        child: Material(
          color: featured ? const Color(0xFF48203E) : context.colors.surface,
          clipBehavior: Clip.antiAlias,
          borderRadius: BorderRadius.circular(featured ? 28 : 21),
          child: InkWell(
            onTap: onTap,
            child: featured
                ? Row(
                    children: [
                      Expanded(
                        flex: 11,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(22, 24, 3, 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                lang == 'en'
                                    ? 'FEATURED SPECIES'
                                    : 'ESPECIE DESTACADA',
                                style: const TextStyle(
                                  color: Color(0xFFF4CDCA),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.5,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                species.commonName,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 37,
                                  fontWeight: FontWeight.w900,
                                  height: 1,
                                  letterSpacing: -1.7,
                                ),
                              ),
                              if (species.scientificName case final name?)
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    name,
                                    style: const TextStyle(
                                      color: Color(0xFFF5DCED),
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              const SizedBox(height: 16),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  color: AppColors.lime,
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 7,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          count,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w800,
                                            color: AppColors.ink,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      const Icon(
                                        Icons.arrow_forward_rounded,
                                        size: 15,
                                        color: AppColors.ink,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 10,
                        child: AspectRatio(
                          aspectRatio: .88,
                          child: ClipRect(
                            child: OverflowBox(
                              maxWidth: double.infinity,
                              child: FractionalTranslation(
                                translation: const Offset(.07, 0),
                                child: ClipOval(
                                  child: SizedBox.square(
                                    dimension: 170,
                                    child: _Specimen(
                                      species: species,
                                      tint: const Color(0xFFFFD4DC),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: ColoredBox(
                          color: tone,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Center(
                                child: FractionallySizedBox(
                                  heightFactor: .94,
                                  child: AspectRatio(
                                    aspectRatio: 1,
                                    child: ClipOval(
                                      child: _Specimen(
                                        species: species,
                                        tint: tone,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const Positioned(
                                right: 9,
                                top: 9,
                                child: Icon(
                                  Icons.north_east_rounded,
                                  size: 15,
                                  color: AppColors.ink,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(13, 10, 12, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              species.commonName,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 18,
                                height: 1.04,
                                letterSpacing: -.65,
                                fontWeight: FontWeight.w800,
                                color: context.colors.onSurface,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              count,
                              style: TextStyle(
                                fontSize: 12,
                                height: 1.15,
                                color: context.colors.onSurfaceVariant,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _Specimen extends StatelessWidget {
  final SpeciesModel species;
  final Color tint;
  const _Specimen({required this.species, required this.tint});
  @override
  Widget build(BuildContext context) {
    final icon = species.iconName;
    final asset = speciesPlateAsset(icon, species.scientificName);
    final illustration = asset == null
        ? Center(child: Icon(Icons.eco_outlined, color: context.colors.primary))
        : Image.asset(
            asset,
            fit: BoxFit.cover,
            color: tint,
            colorBlendMode: BlendMode.modulate,
            excludeFromSemantics: true,
          );
    return CatalogImage(
      id: species.id,
      isSpecies: true,
      initialUrl: species.imageUrl,
      builder: (url) {
        if (url == null ||
            url.isEmpty ||
            (asset != null && speciesPlateUrls[icon] == url)) {
          return illustration;
        }
        return CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.cover,
          placeholder: (context, url) => illustration,
          errorWidget: (context, url, error) => illustration,
        );
      },
    );
  }
}
