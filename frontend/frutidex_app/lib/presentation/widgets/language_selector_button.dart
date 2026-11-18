import 'package:flutter/material.dart';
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

        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              HapticFeedback.selectionClick();
              final newLang = isSpanish ? 'en' : 'es';
              context.read<LanguageCubit>().setLanguage(newLang);

              // Refrescar todos los BLoCs con el nuevo idioma
              context.read<SpeciesBloc>().add(LoadSpeciesEvent(lang: newLang));
              context.read<FavoritesBloc>().add(LoadFavoritesEvent(lang: newLang));

              final varietyState = context.read<VarietyBloc>().state;
              if (varietyState is VarietyLoaded) {
                if (varietyState.isSearch && varietyState.searchQuery != null) {
                  context.read<VarietyBloc>().add(
                        SearchVarietiesEvent(varietyState.searchQuery!, lang: newLang),
                      );
                } else if (varietyState.speciesId != null) {
                  context.read<VarietyBloc>().add(
                        LoadVarietiesBySpeciesEvent(varietyState.speciesId!, lang: newLang),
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
            borderRadius: BorderRadius.circular(20),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.20),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    isSpanish ? '🇪🇸 ES' : '🇺🇸 EN',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 0.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
