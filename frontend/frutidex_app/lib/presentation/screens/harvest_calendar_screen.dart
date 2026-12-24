import '../widgets/theme_selector_button.dart';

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
import '../widgets/country_flag.dart';
import '../widgets/language_selector_button.dart';
import '../widgets/variety_card.dart';
import 'variety_detail_screen.dart';

// Codex (OpenAI) helped redesign the regional harvest calendar.
class HarvestCalendarScreen extends StatelessWidget {
  const HarvestCalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, String>(
      builder: (context, lang) {
        return Scaffold(
          appBar: AppBar(
            title: Text(AppStrings.harvest(lang)),
            actions: const [
              ThemeSelectorButton(),
              LanguageSelectorButton(),
              SizedBox(width: 8),
              CountrySelectorButton(),
              SizedBox(width: 12),
            ],
          ),
          body: BlocBuilder<HarvestCalendarBloc, HarvestCalendarState>(
            builder: (context, state) {
              if (state is HarvestCalendarLoading) {
                return Center(
                  child: CircularProgressIndicator(
                    color: context.colors.primary,
                  ),
                );
              }

              if (state is HarvestCalendarError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: context.colors.error),
                    ),
                  ),
                );
              }

              if (state is HarvestCalendarLoaded) {
                return Column(
                  children: [
                    _WeekControlPanel(state: state, lang: lang),
                    const Divider(height: 0.5),

                    _AgroWeatherBanner(lang: lang),

                    _ResultsHeader(state: state, lang: lang),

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
                                        builder: (_) => VarietyDetailScreen(
                                          initialVariety: variety,
                                        ),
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

class _WeekControlPanel extends StatelessWidget {
  final HarvestCalendarLoaded state;
  final String lang;

  const _WeekControlPanel({required this.state, required this.lang});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 6, 16, 6),
      decoration: BoxDecoration(
        color: context.colors.primaryContainer,
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: BlocBuilder<CountryCubit, CountryInfo>(
                  builder: (context, country) {
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CountryFlag(country.code),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            country.getName(lang),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: context.colors.onSurface,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(width: 4),
              SegmentedButton<int>(
                segments: [
                  ButtonSegment<int>(
                    value: 1,
                    label: Text(
                      AppStrings.southHemisphere(lang),
                      style: const TextStyle(fontSize: 11),
                    ),
                    icon: const Icon(Icons.south, size: 12),
                  ),
                  ButtonSegment<int>(
                    value: 2,
                    label: Text(
                      AppStrings.northHemisphere(lang),
                      style: const TextStyle(fontSize: 11),
                    ),
                    icon: const Icon(Icons.north, size: 12),
                  ),
                ],
                selected: {state.hemisphere},
                onSelectionChanged: (selection) {
                  HapticFeedback.selectionClick();
                  context.read<HarvestCalendarBloc>().add(
                    ChangeHarvestHemisphereEvent(selection.first, lang: lang),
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

          Row(
            children: [
              _WeekButton(
                icon: Icons.remove_rounded,
                enabled: state.currentWeek > 1,
                onTap: () {
                  HapticFeedback.selectionClick();
                  context.read<HarvestCalendarBloc>().add(
                    ChangeHarvestWeekEvent(state.currentWeek - 1, lang: lang),
                  );
                },
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      AppStrings.weekOf52(lang, state.currentWeek),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: context.colors.onSurface,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: context.colors.secondary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        AppStrings.weekMonthSeasonalLabel(
                          state.currentWeek,
                          state.hemisphere,
                          lang,
                        ),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: context.colors.secondary,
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
                    ChangeHarvestWeekEvent(state.currentWeek + 1, lang: lang),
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
              activeTrackColor: context.colors.secondary,
              inactiveTrackColor: context.colors.secondary.withValues(
                alpha: 0.15,
              ),
              thumbColor: context.colors.secondary,
              overlayColor: context.colors.secondary.withValues(alpha: 0.15),
            ),
            child: Slider(
              value: state.currentWeek.toDouble(),
              min: 1,
              max: 52,
              divisions: 51,
              label: AppStrings.weekTag(
                lang,
                state.currentWeek,
                state.currentWeek,
              ),
              onChanged: (val) {
                context.read<HarvestCalendarBloc>().add(
                  ChangeHarvestWeekEvent(val.round(), lang: lang),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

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
                ? context.colors.primary.withValues(alpha: 0.08)
                : context.colors.outlineVariant.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: enabled
                ? context.colors.primary
                : context.colors.onSurfaceVariant.withValues(alpha: 0.3),
            size: 20,
          ),
        ),
      ),
    );
  }
}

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
          future: AgroWeatherService().getWeatherData(
            country.latitude!,
            country.longitude!,
          ),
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
                border: Border.all(
                  color: weather.weatherColor.withValues(alpha: 0.15),
                ),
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
                    child: Icon(
                      weather.weatherIcon,
                      color: weather.weatherColor,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              '${weather.temperature.toStringAsFixed(1)}°C • ${weather.humidity}${lang.toLowerCase().startsWith('en') ? '% RH' : '% HR'}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                '(${country.mainRegion ?? country.getName(lang)})',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: context.colors.onSurfaceVariant,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          weather.getAgronomicAdvice(lang),
                          style: TextStyle(
                            fontSize: 11,
                            color: context.colors.onSurfaceVariant,
                          ),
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
                  color: context.colors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.eco_rounded,
                  size: 16,
                  color: context.colors.primary,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                AppStrings.inHarvestInCountry(
                  lang,
                  country.getName(lang),
                  state.varieties.length,
                ),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: context.colors.onSurface,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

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
                    color: context.colors.onSurfaceVariant.withValues(
                      alpha: 0.06,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.calendar_today_rounded,
                    size: 40,
                    color: context.colors.onSurfaceVariant.withValues(
                      alpha: 0.3,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  AppStrings.noVarietiesInHarvest(
                    lang,
                    country.getName(lang),
                    state.currentWeek,
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: context.colors.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  AppStrings.tryMovingSlider(lang),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: context.colors.onSurfaceVariant,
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
