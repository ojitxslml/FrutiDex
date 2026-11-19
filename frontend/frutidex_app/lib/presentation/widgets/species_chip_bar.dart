import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_theme.dart';
import '../../../domain/models/species_model.dart';

class SpeciesChipBar extends StatelessWidget {
  final List<SpeciesModel> species;
  final SpeciesModel? selectedSpecies;
  final ValueChanged<SpeciesModel> onSelect;

  const SpeciesChipBar({
    super.key,
    required this.species,
    required this.selectedSpecies,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    if (species.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 48,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: species.length,
        separatorBuilder: (_, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final item = species[index];
          final isSelected = selectedSpecies?.id == item.id;
          final color = _getSpeciesColor(item.iconName);

          return FilterChip(
            selected: isSelected,
            showCheckmark: false,
            avatar: CircleAvatar(
              radius: 12,
              backgroundColor: isSelected
                  ? Colors.white
                  : color.withValues(alpha: 0.18),
              child: Icon(
                _getSpeciesIcon(item.iconName),
                size: 14,
                color: isSelected ? color : color,
              ),
            ),
            label: Text(
              '${item.commonName} (${item.varietiesCount})',
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                color: isSelected ? Colors.white : context.colors.onSurface,
                fontSize: 12.5,
              ),
            ),
            selectedColor: color,
            backgroundColor: context.colors.surface,
            side: BorderSide(
              color: isSelected
                  ? color
                  : context.colors.outlineVariant.withValues(alpha: 0.6),
              width: 1,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            onSelected: (_) {
              HapticFeedback.selectionClick();
              onSelect(item);
            },
          );
        },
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

  static IconData _getSpeciesIcon(String? iconName) {
    switch (iconName) {
      case 'cherry':
        return Icons.circle;
      case 'apple':
        return Icons.energy_savings_leaf_rounded;
      case 'grape':
        return Icons.grain_rounded;
      case 'blueberry':
        return Icons.brightness_1_rounded;
      case 'avocado':
        return Icons.eco_rounded;
      case 'peach':
        return Icons.favorite_rounded;
      case 'pear':
        return Icons.eco_outlined;
      case 'plum':
        return Icons.lens_rounded;
      case 'apricot':
        return Icons.wb_sunny_rounded;
      case 'orange':
        return Icons.circle_outlined;
      case 'lemon':
        return Icons.local_florist_rounded;
      case 'mandarin':
        return Icons.album_rounded;
      case 'mango':
        return Icons.terrain_rounded;
      case 'strawberry':
        return Icons.change_history_rounded;
      case 'banana':
        return Icons.nightlight_round;
      case 'pineapple':
        return Icons.nature_rounded;
      case 'fig':
        return Icons.flare_rounded;
      case 'olive':
        return Icons.opacity_rounded;
      case 'almond':
        return Icons.scatter_plot_rounded;
      case 'grapefruit':
        return Icons.donut_large_rounded;
      case 'kiwi':
        return Icons.filter_vintage_rounded;
      case 'raspberry':
        return Icons.bubble_chart_rounded;
      case 'pomegranate':
        return Icons.donut_small_rounded;
      case 'walnut':
        return Icons.hexagon_outlined;
      default:
        return Icons.spa_rounded;
    }
  }
}
