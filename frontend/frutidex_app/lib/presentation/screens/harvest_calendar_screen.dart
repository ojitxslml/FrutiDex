import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/country_data.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../data/services/agro_weather_service.dart';
import '../bloc/country/country_cubit.dart';
import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/harvest_calendar/harvest_calendar_bloc.dart';
import '../bloc/language/language_cubit.dart';
import '../bloc/variety/variety_bloc.dart';
import '../widgets/country_selector_sheet.dart';
import '../widgets/language_selector_button.dart';
import '../widgets/variety_card.dart';
import 'variety_detail_screen.dart';

class HarvestCalendarScreen extends StatelessWidget {
  const HarvestCalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, String>(
      builder: (context, lang) {
        return Scaffold(
          appBar: AppBar(
            title: Text(AppStrings.harvestCalendarTitle(lang)),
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
                                        country.getName(lang),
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
                                segments: [
                                  ButtonSegment<int>(
                                    value: 1,
                                    label: Text(AppStrings.southHemisphere(lang), style: const TextStyle(fontSize: 11)),
                                    icon: const Icon(Icons.south, size: 12),
                                  ),
                                  ButtonSegment<int>(
                                    value: 2,
                                    label: Text(AppStrings.northHemisphere(lang), style: const TextStyle(fontSize: 11)),
                                    icon: const Icon(Icons.north, size: 12),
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
                                      AppStrings.weekOf52(lang, state.currentWeek),
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                    Text(
                                      AppStrings.weekMonthSeasonalLabel(state.currentWeek, state.hemisphere, lang),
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
                            label: AppStrings.weekTag(lang, state.currentWeek, state.currentWeek),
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

                    // Clima y Fenología en Vivo en el Valle Productivo
                    BlocBuilder<CountryCubit, CountryInfo>(
                      builder: (context, country) {
                        if (country.latitude == null || country.longitude == null) {
                          return const SizedBox.shrink();
                        }
                        return FutureBuilder<AgroWeatherData?>(
                          future: AgroWeatherService().getWeatherData(country.latitude!, country.longitude!),
                          builder: (context, snapshot) {
                            if (!snapshot.hasData || snapshot.data == null) {
                              return const SizedBox.shrink();
                            }
                            final weather = snapshot.data!;
                            return Container(
                              margin: const EdgeInsets.fromLTRB(16, 10, 16, 2),
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: weather.weatherColor.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: weather.weatherColor.withValues(alpha: 0.2)),
                              ),
                              child: Row(
                                children: [
                                  Icon(weather.weatherIcon, color: weather.weatherColor, size: 22),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              '${weather.temperature.toStringAsFixed(1)}°C • ${weather.humidity}% HR',
                                              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                                            ),
                                            const SizedBox(width: 6),
                                            Expanded(
                                              child: Text(
                                                '(${country.mainRegion ?? country.getName(lang)})',
                                                style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          weather.getAgronomicAdvice(lang),
                                          style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),

                    // 3. Encabezado de Resultados
                    BlocBuilder<CountryCubit, CountryInfo>(
                      builder: (context, country) {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
                          child: Row(
                            children: [
                              const Icon(Icons.eco, size: 18, color: AppColors.primary),
                              const SizedBox(width: 6),
                              Text(
                                AppStrings.inHarvestInCountry(lang, country.getName(lang), state.varieties.length),
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    // 4. Lista de Variedades
                    Expanded(
                      child: state.varieties.isEmpty
                          ? BlocBuilder<CountryCubit, CountryInfo>(
                              builder: (context, country) {
                                return Center(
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
                                          AppStrings.noVarietiesInHarvest(lang, country.getName(lang), state.currentWeek),
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.textPrimary,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          AppStrings.tryMovingSlider(lang),
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: AppColors.textSecondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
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
      },
    );
  }
}
