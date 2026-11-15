import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/models/species_model.dart';
import '../bloc/language/language_cubit.dart';

class SpeciesCardLarge extends StatelessWidget {
  final SpeciesModel species;
  final VoidCallback onTap;

  const SpeciesCardLarge({
    super.key,
    required this.species,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getSpeciesColor(species.iconName);
    final imageUrl = (species.imageUrl != null && species.imageUrl!.isNotEmpty)
        ? species.imageUrl!
        : _getSpeciesImageUrl(species.iconName);

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 170,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 1. Imagen de fondo
              CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                memCacheWidth: 600,
                memCacheHeight: 340,
                placeholder: (context, url) => Container(color: color),
                errorWidget: (context, url, error) => Container(color: color),
              ),

              // 2. Degradado oscuro para legibilidad
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [
                      color.withValues(alpha: 0.3),
                      Colors.black.withValues(alpha: 0.85),
                    ],
                  ),
                ),
              ),

              // 3. Contenido
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Badge superior con conteo
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white30),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.inventory_2_outlined, color: Colors.white, size: 14),
                              const SizedBox(width: 5),
                              BlocBuilder<LanguageCubit, String>(
                                builder: (context, lang) {
                                  return Text(
                                    AppStrings.varietiesCount(lang, species.varietiesCount),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12,
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: Colors.white.withValues(alpha: 0.2),
                          child: const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                        ),
                      ],
                    ),

                    // Títulos y Nombres
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          species.commonName.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.8,
                          ),
                        ),
                        if (species.scientificName != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            species.scientificName!,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 14,
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                        if (species.description != null) ...[
                          const SizedBox(height: 6),
                          Text(
                            species.description!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.75),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Color _getSpeciesColor(String? iconName) {
    switch (iconName) {
      case 'cherry':
        return AppColors.cherry;
      case 'apple':
        return AppColors.apple;
      case 'grape':
        return AppColors.grape;
      case 'blueberry':
        return AppColors.blueberry;
      case 'avocado':
        return AppColors.avocado;
      case 'peach':
        return AppColors.peach;
      case 'pear':
        return AppColors.pear;
      case 'plum':
        return AppColors.plum;
      case 'apricot':
        return AppColors.apricot;
      case 'orange':
        return AppColors.orange;
      case 'lemon':
        return AppColors.lemon;
      case 'mandarin':
        return AppColors.mandarin;
      case 'mango':
        return AppColors.mango;
      case 'strawberry':
        return AppColors.strawberry;
      case 'banana':
        return AppColors.banana;
      case 'pineapple':
        return AppColors.pineapple;
      case 'fig':
        return AppColors.fig;
      case 'olive':
        return AppColors.olive;
      case 'almond':
        return AppColors.almond;
      case 'grapefruit':
        return AppColors.grapefruit;
      case 'kiwi':
        return AppColors.kiwi;
      case 'raspberry':
        return AppColors.raspberry;
      case 'pomegranate':
        return AppColors.pomegranate;
      case 'walnut':
        return AppColors.walnut;
      default:
        return AppColors.primary;
    }
  }

  static String _getSpeciesImageUrl(String? iconName) {
    switch (iconName) {
      case 'cherry':
        return 'https://images.unsplash.com/photo-1559181567-c3190ca9959b?auto=format&fit=crop&w=600&q=80';
      case 'apple':
        return 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&fit=crop&w=600&q=80';
      case 'grape':
        return 'https://images.unsplash.com/photo-1537640538966-79f369143f8f?auto=format&fit=crop&w=600&q=80';
      case 'blueberry':
        return 'https://images.unsplash.com/photo-1498557850523-fd3d118b962e?auto=format&fit=crop&w=600&q=80';
      case 'avocado':
        return 'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?auto=format&fit=crop&w=600&q=80';
      case 'peach':
        return 'https://images.unsplash.com/photo-1639038314084-633ef7f24492?auto=format&fit=crop&w=600&q=80';
      case 'pear':
        return 'https://images.unsplash.com/photo-1615484477778-ca3b77940c25?auto=format&fit=crop&w=600&q=80';
      case 'plum':
        return 'https://images.unsplash.com/photo-1564750497011-ead0ce4b9448?auto=format&fit=crop&w=600&q=80';
      case 'apricot':
        return 'https://images.unsplash.com/photo-1501746877-14782df58970?auto=format&fit=crop&w=600&q=80';
      case 'orange':
        return 'https://images.unsplash.com/photo-1547514701-42782101795e?auto=format&fit=crop&w=600&q=80';
      case 'lemon':
        return 'https://images.unsplash.com/photo-1534531173927-aeb928d54385?auto=format&fit=crop&w=600&q=80';
      case 'mandarin':
        return 'https://images.unsplash.com/photo-1557800636-894a64c1696f?auto=format&fit=crop&w=600&q=80';
      case 'mango':
        return 'https://images.unsplash.com/photo-1553279768-865429fa0078?auto=format&fit=crop&w=600&q=80';
      case 'strawberry':
        return 'https://images.unsplash.com/photo-1464965911861-746a04b4bca6?auto=format&fit=crop&w=600&q=80';
      case 'banana':
        return 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?auto=format&fit=crop&w=600&q=80';
      case 'pineapple':
        return 'https://images.unsplash.com/photo-1550258987-190a2d41a8ba?auto=format&fit=crop&w=600&q=80';
      case 'fig':
        return 'https://images.unsplash.com/photo-1635341814161-d696d538542c?auto=format&fit=crop&w=600&q=80';
      case 'olive':
        return 'https://images.unsplash.com/photo-1634657443172-efbae44fd04b?auto=format&fit=crop&w=600&q=80';
      case 'almond':
        return 'https://images.unsplash.com/photo-1641430470762-13c3489762e7?auto=format&fit=crop&w=600&q=80';
      case 'grapefruit':
        return 'https://images.unsplash.com/photo-1577234286642-fc512a5f8f11?auto=format&fit=crop&w=600&q=80';
      case 'kiwi':
        return 'https://images.unsplash.com/photo-1585059895524-72359e06133a?auto=format&fit=crop&w=600&q=80';
      case 'raspberry':
        return 'https://images.unsplash.com/photo-1563377233016-bf8238cd43a2?auto=format&fit=crop&w=600&q=80';
      case 'pomegranate':
        return 'https://images.unsplash.com/photo-1654648742474-7f22ca616d0b?auto=format&fit=crop&w=600&q=80';
      case 'walnut':
        return 'https://images.unsplash.com/photo-1524593000379-d4729b2c4f99?auto=format&fit=crop&w=600&q=80';
      default:
        return 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?auto=format&fit=crop&w=600&q=80';
    }
  }
}

