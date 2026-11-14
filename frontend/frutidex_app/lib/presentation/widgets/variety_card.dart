import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/models/variety_model.dart';
import '../bloc/language/language_cubit.dart';

class VarietyCard extends StatelessWidget {
  final VarietyModel variety;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;

  const VarietyCard({
    super.key,
    required this.variety,
    required this.onTap,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final swatchColor = _parseHexColor(variety.hexColorSample);

    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Imagen o Avatar visual
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 76,
                  height: 76,
                  child: variety.imageUrl != null && variety.imageUrl!.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: variety.imageUrl!,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: swatchColor.withValues(alpha: 0.2),
                            child: const Center(
                              child: SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: swatchColor.withValues(alpha: 0.2),
                            child: Icon(Icons.eco, color: swatchColor, size: 32),
                          ),
                        )
                      : Container(
                          color: swatchColor.withValues(alpha: 0.2),
                          child: Icon(Icons.eco, color: swatchColor, size: 32),
                        ),
                ),
              ),
              const SizedBox(width: 14),

              // 2. Información técnica principal
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (variety.speciesCommonName != null) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        margin: const EdgeInsets.only(bottom: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: AppColors.primary.withValues(alpha: 0.25),
                            width: 0.8,
                          ),
                        ),
                        child: Text(
                          variety.speciesCommonName!.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.4,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ),
                    ],
                    Row(
                      children: [
                        // Círculo de color real de la piel
                        Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: swatchColor,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black12, width: 1),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            variety.name,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    if (variety.breederOrigin != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        variety.breederOrigin!,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    const SizedBox(height: 8),

                    // Badges técnicos (Brix y Calibre)
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        if (variety.brixMin != null && variety.brixMax != null)
                          _buildTechBadge(
                            icon: Icons.water_drop,
                            label: '${variety.brixMin!.toStringAsFixed(0)}-${variety.brixMax!.toStringAsFixed(0)}° Brix',
                            color: AppColors.accent,
                          ),
                        if (variety.caliberStandard != null)
                          _buildTechBadge(
                            icon: Icons.straighten,
                            label: variety.caliberStandard!,
                            color: AppColors.primary,
                          ),
                      ],
                    ),
                  ],
                ),
              ),

              // 3. Botón de favorito
              BlocBuilder<LanguageCubit, String>(
                builder: (context, lang) {
                  return IconButton(
                    icon: Icon(
                      variety.isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: variety.isFavorite ? Colors.red : AppColors.textSecondary,
                    ),
                    onPressed: onToggleFavorite,
                    tooltip: variety.isFavorite
                        ? AppStrings.removeFromFavorites(lang)
                        : AppStrings.addToFavorites(lang),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTechBadge({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  static Color _parseHexColor(String? hexString) {
    if (hexString == null || hexString.isEmpty) return AppColors.primary;
    final clean = hexString.replaceAll('#', '');
    if (clean.length == 6) {
      return Color(int.parse('FF$clean', radix: 16));
    }
    return AppColors.primary;
  }
}
