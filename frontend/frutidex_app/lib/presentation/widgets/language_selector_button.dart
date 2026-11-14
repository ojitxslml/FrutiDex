import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/harvest_calendar/harvest_calendar_bloc.dart';
import '../bloc/language/language_cubit.dart';
import '../bloc/species/species_bloc.dart';

class LanguageSelectorButton extends StatelessWidget {
  const LanguageSelectorButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, String>(
      builder: (context, currentLang) {
        final isSpanish = currentLang == 'es';

        return InkWell(
          onTap: () {
            final newLang = isSpanish ? 'en' : 'es';
            context.read<LanguageCubit>().setLanguage(newLang);

            // Refrescar los BLoCs con el nuevo idioma
            context.read<SpeciesBloc>().add(LoadSpeciesEvent(lang: newLang));
            context.read<FavoritesBloc>().add(LoadFavoritesEvent(lang: newLang));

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
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white30),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isSpanish ? '🇪🇸 ES' : '🇺🇸 EN',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

