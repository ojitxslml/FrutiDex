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

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Hero(
        tag: 'species_${species.id}',
        child: Material(
          color: Colors.transparent,
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.25),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // 1. Background image with shimmer placeholder
                    CachedNetworkImage(
                      imageUrl: imageUrl,
                      fit: BoxFit.cover,
                      memCacheWidth: 600,
                      memCacheHeight: 360,
                      placeholder: (context, url) => _ShimmerPlaceholder(color: color),
                      errorWidget: (context, url, error) => Container(
                        color: color,
                        child: Center(
                          child: Icon(Icons.eco, color: Colors.white.withValues(alpha: 0.3), size: 48),
                        ),
                      ),
                    ),

                    // 2. Gradient overlay for text legibility
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: const [0.0, 0.4, 1.0],
                          colors: [
                            Colors.black.withValues(alpha: 0.1),
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.82),
                          ],
                        ),
                      ),
                    ),

                    // 3. Content
                    Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Top row: variety count badge + arrow
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _VarietyCountBadge(species: species),
                              Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.3),
                                    width: 1.5,
                                  ),
                                ),
                                child: const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
                              ),
                            ],
                          ),

                          // Bottom: titles
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                species.commonName.toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.5,
                                  height: 1.1,
                                ),
                              ),
                              if (species.scientificName != null) ...[
                                const SizedBox(height: 3),
                                Text(
                                  species.scientificName!,
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.80),
                                    fontSize: 13,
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
                                    color: Colors.white.withValues(alpha: 0.70),
                                    fontSize: 12,
                                    height: 1.3,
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

class _VarietyCountBadge extends StatelessWidget {
  final SpeciesModel species;
  const _VarietyCountBadge({required this.species});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, String>(
      builder: (context, lang) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.grid_view_rounded, color: Colors.white, size: 14),
              const SizedBox(width: 6),
              Text(
                AppStrings.varietiesCount(lang, species.varietiesCount),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Shimmer placeholder for image loading
class _ShimmerPlaceholder extends StatefulWidget {
  final Color color;
  const _ShimmerPlaceholder({required this.color});

  @override
  State<_ShimmerPlaceholder> createState() => _ShimmerPlaceholderState();
}

class _ShimmerPlaceholderState extends State<_ShimmerPlaceholder>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.3, end: 0.7).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                widget.color.withValues(alpha: _animation.value),
                widget.color.withValues(alpha: _animation.value * 0.5),
                widget.color.withValues(alpha: _animation.value),
              ],
            ),
          ),
        );
      },
    );
  }
}
