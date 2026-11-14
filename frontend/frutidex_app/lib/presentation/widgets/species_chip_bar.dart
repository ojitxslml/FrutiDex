import 'package:flutter/material.dart';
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
              backgroundColor: isSelected ? Colors.white : color.withValues(alpha: 0.2),
              child: Icon(
                _getSpeciesIcon(item.iconName),
                size: 14,
                color: isSelected ? color : color,
              ),
            ),
            label: Text(
              '${item.commonName} (${item.varietiesCount})',
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                color: isSelected ? Colors.white : AppColors.textPrimary,
                fontSize: 13,
              ),
            ),
            selectedColor: color,
            backgroundColor: AppColors.surface,
            side: BorderSide(
              color: isSelected ? color : AppColors.divider,
              width: 1,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            onSelected: (_) => onSelect(item),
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
      default:
        return AppColors.primary;
    }
  }

  static IconData _getSpeciesIcon(String? iconName) {
    switch (iconName) {
      case 'cherry':
        return Icons.circle;
      case 'apple':
        return Icons.energy_savings_leaf;
      case 'grape':
        return Icons.grain;
      case 'blueberry':
        return Icons.brightness_1;
      case 'avocado':
        return Icons.eco;
      default:
        return Icons.spa;
    }
  }
}
