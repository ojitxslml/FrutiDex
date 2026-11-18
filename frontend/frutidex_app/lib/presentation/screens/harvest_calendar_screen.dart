import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                );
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
                    // 1. Week & hemisphere control panel
                    _WeekControlPanel(state: state, lang: lang),
                    const Divider(height: 0.5),

                    // 2. Agro-weather card
                    _AgroWeatherBanner(lang: lang),

                    // 3. Results header
                    _ResultsHeader(state: state, lang: lang),

                    // 4. Variety list
                    Expanded(
                      child: state.varieties.isEmpty
                          ? _EmptyHarvestState(state: state, lang: lang)
                          : ListView.builder(
                              padding: const EdgeInsets.only(bottom: 24),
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

/// Compact week selection panel with slider and hemisphere toggle
class _WeekControlPanel extends StatelessWidget {
  final HarvestCalendarLoaded state;
  final String lang;

  const _WeekControlPanel({required this.state, required this.lang});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Column(
        children: [
          // Country & hemisphere row
          Row(
            children: [
              BlocBuilder<CountryCubit, CountryInfo>(
                builder: (context, country) {
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(country.flag, style: const TextStyle(fontSize: 20)),
                      const SizedBox(width: 8),
                      Text(
                        country.getName(lang),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const Spacer(),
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
                  HapticFeedback.selectionClick();
                  context.read<HarvestCalendarBloc>().add(
                        ChangeHarvestHemisphereEvent(selection.first),
                      );
                },
                style: ButtonStyle(
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Week display & controls
          Row(
            children: [
              _WeekButton(
                icon: Icons.remove_rounded,
                enabled: state.currentWeek > 1,
                onTap: () {
                  HapticFeedback.selectionClick();
                  context.read<HarvestCalendarBloc>().add(
                        ChangeHarvestWeekEvent(state.currentWeek - 1),
                      );
                },
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      AppStrings.weekOf52(lang, state.currentWeek),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        AppStrings.weekMonthSeasonalLabel(state.currentWeek, state.hemisphere, lang),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.accent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              _WeekButton(
                icon: Icons.add_rounded,
                enabled: state.currentWeek < 52,
                onTap: () {
                  HapticFeedback.selectionClick();
                  context.read<HarvestCalendarBloc>().add(
                        ChangeHarvestWeekEvent(state.currentWeek + 1),
                      );
                },
              ),
            ],
          ),
          const SizedBox(height: 4),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 4,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
              activeTrackColor: AppColors.accent,
              inactiveTrackColor: AppColors.accent.withValues(alpha: 0.15),
              thumbColor: AppColors.accent,
              overlayColor: AppColors.accent.withValues(alpha: 0.15),
            ),
            child: Slider(
              value: state.currentWeek.toDouble(),
              min: 1,
              max: 52,
              divisions: 51,
              label: AppStrings.weekTag(lang, state.currentWeek, state.currentWeek),
              onChanged: (val) {
                context.read<HarvestCalendarBloc>().add(
                      ChangeHarvestWeekEvent(val.round()),
                    );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Round increment/decrement button for week control
class _WeekButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _WeekButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: enabled
                ? AppColors.primary.withValues(alpha: 0.08)
                : AppColors.divider.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: enabled ? AppColors.primary : AppColors.textSecondary.withValues(alpha: 0.3),
            size: 20,
          ),
        ),
      ),
    );
  }
}

/// Agro-weather mini banner
class _AgroWeatherBanner extends StatelessWidget {
  final String lang;
  const _AgroWeatherBanner({required this.lang});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountryCubit, CountryInfo>(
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
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: weather.weatherColor.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: weather.weatherColor.withValues(alpha: 0.15)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: weather.weatherColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(weather.weatherIcon, color: weather.weatherColor, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              '${weather.temperature.toStringAsFixed(1)}°C • ${weather.humidity}% HR',
                              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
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
                        const SizedBox(height: 2),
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
    );
  }
}

/// Results count header
class _ResultsHeader extends StatelessWidget {
  final HarvestCalendarLoaded state;
  final String lang;

  const _ResultsHeader({required this.state, required this.lang});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountryCubit, CountryInfo>(
      builder: (context, country) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.eco_rounded, size: 16, color: AppColors.primary),
              ),
              const SizedBox(width: 10),
              Text(
                AppStrings.inHarvestInCountry(lang, country.getName(lang), state.varieties.length),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Empty state for no harvest results
class _EmptyHarvestState extends StatelessWidget {
  final HarvestCalendarLoaded state;
  final String lang;

  const _EmptyHarvestState({required this.state, required this.lang});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountryCubit, CountryInfo>(
      builder: (context, country) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.textSecondary.withValues(alpha: 0.06),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.calendar_today_rounded,
                    size: 40,
                    color: AppColors.textSecondary.withValues(alpha: 0.3),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  AppStrings.noVarietiesInHarvest(lang, country.getName(lang), state.currentWeek),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  AppStrings.tryMovingSlider(lang),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.4,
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
