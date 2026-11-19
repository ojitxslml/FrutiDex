import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/harvest_calendar/harvest_calendar_bloc.dart';
import '../bloc/language/language_cubit.dart';
import '../bloc/species/species_bloc.dart';
import '../bloc/variety/variety_bloc.dart';

class LanguageSelectorButton extends StatelessWidget {
  const LanguageSelectorButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, String>(
      builder: (context, currentLang) {
        final isSpanish = currentLang == 'es';

        return TextButton(
          style: TextButton.styleFrom(
            backgroundColor: context.colors.surfaceContainerHighest,
            foregroundColor: context.colors.onSurface,
            minimumSize: const Size(42, 38),
            padding: const EdgeInsets.symmetric(horizontal: 10),
          ),
          onPressed: () {
            HapticFeedback.selectionClick();
            final newLang = isSpanish ? 'en' : 'es';
            context.read<LanguageCubit>().setLanguage(newLang);

            context.read<SpeciesBloc>().add(LoadSpeciesEvent(lang: newLang));
            context.read<FavoritesBloc>().add(
              LoadFavoritesEvent(lang: newLang),
            );

            final varietyState = context.read<VarietyBloc>().state;
            if (varietyState is VarietyLoaded) {
              if (varietyState.isSearch && varietyState.searchQuery != null) {
                context.read<VarietyBloc>().add(
                  SearchVarietiesEvent(
                    varietyState.searchQuery!,
                    lang: newLang,
                  ),
                );
              } else if (varietyState.speciesId != null) {
                context.read<VarietyBloc>().add(
                  LoadVarietiesBySpeciesEvent(
                    varietyState.speciesId!,
                    lang: newLang,
                  ),
                );
              }
            }

            final harvestState = context.read<HarvestCalendarBloc>().state;
            if (harvestState is HarvestCalendarLoaded) {
              context.read<HarvestCalendarBloc>().add(
                LoadHarvestCalendarEvent(
                  week: harvestState.currentWeek,
                  hemisphere: harvestState.hemisphere,
                  country: harvestState.country,
                  lang: newLang,
                ),
              );
            }
          },
          child: Text(
            isSpanish ? 'ES' : 'EN',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
          ),
        );
      },
    );
  }
}
