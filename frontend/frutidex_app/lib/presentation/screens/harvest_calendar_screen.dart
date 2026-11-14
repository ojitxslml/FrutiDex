import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/country_data.dart';
import '../../../core/theme/app_theme.dart';
import '../bloc/country/country_cubit.dart';
import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/harvest_calendar/harvest_calendar_bloc.dart';
import '../bloc/variety/variety_bloc.dart';
import '../widgets/country_selector_sheet.dart';
import '../widgets/language_selector_button.dart';
import '../widgets/variety_card.dart';
import 'variety_detail_screen.dart';

class HarvestCalendarScreen extends StatelessWidget {
  const HarvestCalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendario de Cosecha'),
        actions: const [
          LanguageSelectorButton(),
          SizedBox(width: 8),
          CountrySelectorButton(),
          SizedBox(width: 12),
        ],
      ),
      body: BlocBuilder<HarvestCalendarBloc, HarvestCalendarState>(
        builder: (context, state) {
          if (state is HarvestCalendarLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is HarvestCalendarError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  state.message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.error),
                ),
              ),
            );
          }

          if (state is HarvestCalendarLoaded) {
            return Column(
              children: [
                // 1. Panel de selección de País y Semana
                Container(
                  color: AppColors.surface,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Column(
                    children: [
                      // Fila de país actual y hemisferio
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          BlocBuilder<CountryCubit, CountryInfo>(
                            builder: (context, country) {
                              return Row(
                                children: [
                                  Text(country.flag, style: const TextStyle(fontSize: 20)),
                                  const SizedBox(width: 6),
                                  Text(
                                    country.name,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                          SegmentedButton<int>(
                            segments: const [
                              ButtonSegment<int>(
                                value: 1,
                                label: Text('Sur', style: TextStyle(fontSize: 11)),
                                icon: Icon(Icons.south, size: 12),
                              ),
                              ButtonSegment<int>(
                                value: 2,
                                label: Text('Norte', style: TextStyle(fontSize: 11)),
                                icon: Icon(Icons.north, size: 12),
                              ),
                            ],
                            selected: {state.hemisphere},
                            onSelectionChanged: (selection) {
                              context.read<HarvestCalendarBloc>().add(
                                    ChangeHarvestHemisphereEvent(selection.first),
                                  );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // 2. Control de Semana
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            color: AppColors.primary,
                            onPressed: state.currentWeek > 1
                                ? () {
                                    context.read<HarvestCalendarBloc>().add(
                                          ChangeHarvestWeekEvent(state.currentWeek - 1),
                                        );
                                  }
                                : null,
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  'Semana ${state.currentWeek} de 52',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  _getWeekMonthLabel(state.currentWeek, state.hemisphere),
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.accent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline),
                            color: AppColors.primary,
                            onPressed: state.currentWeek < 52
                                ? () {
                                    context.read<HarvestCalendarBloc>().add(
                                          ChangeHarvestWeekEvent(state.currentWeek + 1),
                                        );
                                  }
                                : null,
                          ),
                        ],
                      ),
                      Slider(
                        value: state.currentWeek.toDouble(),
                        min: 1,
                        max: 52,
                        divisions: 51,
                        activeColor: AppColors.accent,
                        label: 'Semana ${state.currentWeek}',
                        onChanged: (val) {
                          context.read<HarvestCalendarBloc>().add(
                                ChangeHarvestWeekEvent(val.round()),
                              );
                        },
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),

                // 3. Encabezado de Resultados
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
                  child: Row(
                    children: [
                      const Icon(Icons.eco, size: 18, color: AppColors.primary),
                      const SizedBox(width: 6),
                      Text(
                        'En Cosecha en ${state.country} (${state.varieties.length})',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),

                // 4. Lista de Variedades
                Expanded(
                  child: state.varieties.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.calendar_today,
                                  size: 54,
                                  color: AppColors.textSecondary.withValues(alpha: 0.4),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'No hay variedades en pico de cosecha en ${state.country} para la semana ${state.currentWeek}.',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Prueba moviendo el control deslizante a las semanas de primavera/verano del país o toca arriba a la derecha para cambiar de país.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: state.varieties.length,
                          itemBuilder: (context, index) {
                            final variety = state.varieties[index];
                            return VarietyCard(
                              variety: variety,
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        VarietyDetailScreen(initialVariety: variety),
                                  ),
                                );
                              },
                              onToggleFavorite: () {
                                context.read<VarietyBloc>().add(
                                      ToggleVarietyFavoriteEvent(variety.id),
                                    );
                                context.read<FavoritesBloc>().add(
                                      ToggleFavoriteStatusEvent(variety.id),
                                    );
                              },
                            );
                          },
                        ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  static String _getWeekMonthLabel(int week, int hemisphere) {
    if (hemisphere == 1) {
      // Hemisferio Sur
      if (week <= 4) return 'Enero (Pleno Verano)';
      if (week <= 8) return 'Febrero (Cosecha Media)';
      if (week <= 13) return 'Marzo (Otoño / Tardías)';
      if (week <= 17) return 'Abril (Poscosecha)';
      if (week <= 21) return 'Mayo (Reposo Vegetativo)';
      if (week <= 26) return 'Junio (Invierno)';
      if (week <= 30) return 'Julio (Poda)';
      if (week <= 35) return 'Agosto (Brotación)';
      if (week <= 39) return 'Septiembre (Floración Primavera)';
      if (week <= 44) return 'Octubre (Cuaje de Fruto)';
      if (week <= 48) return 'Noviembre (Cosecha Temprana Primor)';
      return 'Diciembre (Pico Cosecha Cerezas)';
    } else {
      // Hemisferio Norte
      if (week <= 4) return 'Enero (Invierno / Reposo)';
      if (week <= 8) return 'Febrero (Invierno)';
      if (week <= 13) return 'Marzo (Inicios Primavera)';
      if (week <= 17) return 'Abril (Floración)';
      if (week <= 21) return 'Mayo (Cosecha Temprana)';
      if (week <= 26) return 'Junio (Pico Cosecha Cerezas)';
      if (week <= 30) return 'Julio (Pleno Verano)';
      if (week <= 35) return 'Agosto (Cosecha Media)';
      if (week <= 39) return 'Septiembre (Cosecha Tardía)';
      if (week <= 44) return 'Octubre (Otoño)';
      if (week <= 48) return 'Noviembre (Poscosecha)';
      return 'Diciembre (Invierno)';
    }
  }
}
