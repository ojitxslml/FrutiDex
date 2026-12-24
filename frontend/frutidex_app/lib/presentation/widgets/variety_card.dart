import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'catalog_image.dart';

import 'package:flutter/services.dart';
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

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(21),
          border: Border.all(
            color: context.colors.outlineVariant.withValues(alpha: 0.5),
          ),
          boxShadow: [
            BoxShadow(
              color: context.colors.onSurface.withValues(alpha: 0.025),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(21),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(21),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Hero(
                    tag: 'variety_img_${variety.id}',
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: SizedBox(
                        width: 82,
                        height: 88,
                        child: CatalogImage(
                          id: variety.id,
                          initialUrl: variety.imageUrl,
                          builder: (url) => url != null && url.isNotEmpty
                              ? CachedNetworkImage(
                                  imageUrl: url,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Container(
                                    color: swatchColor.withValues(alpha: 0.15),
                                    child: Center(
                                      child: SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: swatchColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Container(
                                        color: swatchColor.withValues(
                                          alpha: 0.15,
                                        ),
                                        child: Icon(
                                          Icons.eco_rounded,
                                          color: swatchColor,
                                          size: 28,
                                        ),
                                      ),
                                )
                              : Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        swatchColor.withValues(alpha: 0.2),
                                        swatchColor.withValues(alpha: 0.1),
                                      ],
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.eco_rounded,
                                    color: swatchColor,
                                    size: 28,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (variety.speciesCommonName != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: context.colors.primary.withValues(
                                  alpha: 0.08,
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                variety.speciesCommonName!.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                  color: context.colors.primary,
                                ),
                              ),
                            ),
                          ),

                        Row(
                          children: [
                            Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: swatchColor,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: swatchColor.withValues(alpha: 0.4),
                                    blurRadius: 4,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Text(
                                variety.name,
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15,
                                    ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),

                        if (variety.breederOrigin != null) ...[
                          const SizedBox(height: 2),
                          BlocBuilder<LanguageCubit, String>(
                            builder: (context, lang) => Text(
                              AppStrings.localizeOrigin(
                                variety.breederOrigin!,
                                lang,
                              ),
                              style: TextStyle(
                                fontSize: 12,
                                color: context.colors.onSurfaceVariant
                                    .withValues(alpha: 0.8),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                        const SizedBox(height: 8),

                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            if (variety.brixMin != null &&
                                variety.brixMax != null)
                              _buildTechBadge(
                                icon: Icons.water_drop_rounded,
                                label:
                                    '${variety.brixMin!.toStringAsFixed(0)}-${variety.brixMax!.toStringAsFixed(0)}° Brix',
                                color: context.colors.secondary,
                              ),
                            if (variety.caliberStandard != null)
                              _buildTechBadge(
                                icon: Icons.straighten_rounded,
                                label: variety.caliberStandard!,
                                color: context.colors.primary,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  BlocBuilder<LanguageCubit, String>(
                    builder: (context, lang) {
                      return _FavoriteButton(
                        isFavorite: variety.isFavorite,
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          onToggleFavorite();
                        },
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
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

class _FavoriteButton extends StatefulWidget {
  final bool isFavorite;
  final VoidCallback onPressed;
  final String tooltip;

  const _FavoriteButton({
    required this.isFavorite,
    required this.onPressed,
    required this.tooltip,
  });

  @override
  State<_FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<_FavoriteButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.3), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void didUpdateWidget(covariant _FavoriteButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isFavorite != oldWidget.isFavorite && widget.isFavorite) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: IconButton(
        icon: Icon(
          widget.isFavorite
              ? Icons.favorite_rounded
              : Icons.favorite_outline_rounded,
          color: widget.isFavorite
              ? Colors.red
              : context.colors.onSurfaceVariant.withValues(alpha: 0.5),
          size: 22,
        ),
        onPressed: widget.onPressed,
        tooltip: widget.tooltip,
        splashRadius: 20,
      ),
    );
  }
}
