import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/country_data.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/models/species_model.dart';
import '../bloc/country/country_cubit.dart';
import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/language/language_cubit.dart';
import '../bloc/species/species_bloc.dart';
import '../bloc/variety/variety_bloc.dart';
import '../widgets/country_selector_sheet.dart';
import '../widgets/country_flag.dart';
import '../../../data/database/species_plates.dart';
import '../widgets/language_selector_button.dart';
import '../widgets/variety_card.dart';
import 'variety_detail_screen.dart';

// Codex (OpenAI) helped redesign the header and variety list.
class SpeciesVarietiesScreen extends StatefulWidget {
  final SpeciesModel species;

  const SpeciesVarietiesScreen({super.key, required this.species});

  @override
  State<SpeciesVarietiesScreen> createState() => _SpeciesVarietiesScreenState();
}

class _SpeciesVarietiesScreenState extends State<SpeciesVarietiesScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    final lang = context.read<LanguageCubit>().state;
    context.read<VarietyBloc>().add(
      LoadVarietiesBySpeciesEvent(widget.species.id, lang: lang),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, String>(
      builder: (context, lang) {
        final speciesState = context.watch<SpeciesBloc>().state;
        final plate = speciesPlateAsset(
          widget.species.iconName,
          widget.species.scientificName,
        );
        String currentSpeciesName = widget.species.commonName;
        int currentVarietiesCount = widget.species.varietiesCount;
        if (speciesState is SpeciesLoaded) {
          final matched = speciesState.species.where(
            (s) => s.id == widget.species.id,
          );
          if (matched.isNotEmpty) {
            currentSpeciesName = matched.first.commonName;
            currentVarietiesCount = matched.first.varietiesCount;
          }
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(currentSpeciesName),
            actions: const [
              LanguageSelectorButton(),
              SizedBox(width: 8),
              CountrySelectorButton(),
              SizedBox(width: 12),
            ],
          ),
          body: Column(
            children: [
              Container(
                margin: const EdgeInsets.fromLTRB(16, 12, 16, 6),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: context.colors.primaryContainer,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 64,
                      height: 70,
                      decoration: BoxDecoration(
                        color: context.colors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: plate != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(plate, fit: BoxFit.cover),
                            )
                          : Icon(
                              Icons.eco_rounded,
                              color: context.colors.primary,
                              size: 24,
                            ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  currentSpeciesName,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: context.colors.onSurface,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: context.colors.primary.withValues(
                                    alpha: 0.09,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  AppStrings.varietiesCount(
                                    lang,
                                    currentVarietiesCount,
                                  ),
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: context.colors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (widget.species.scientificName != null) ...[
                            const SizedBox(height: 2),
                            Text(
                              widget.species.scientificName!,
                              style: TextStyle(
                                fontSize: 12,
                                fontStyle: FontStyle.italic,
                                color: context.colors.onSurfaceVariant,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                          const SizedBox(height: 4),
                          BlocBuilder<CountryCubit, CountryInfo>(
                            builder: (context, country) {
                              return Row(
                                children: [
                                  CountryFlag(country.code, width: 18),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      AppStrings.calibratedForCountry(
                                        lang,
                                        country.getName(lang),
                                      ),
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w600,
                                        color: context.colors.secondary,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
                child: TextField(
                  controller: _searchController,
                  focusNode: _searchFocusNode,
                  decoration: InputDecoration(
                    hintText: AppStrings.searchSpeciesVarietiesHint(
                      lang,
                      currentSpeciesName,
                    ),
                    prefixIcon: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        _isSearching
                            ? Icons.manage_search_rounded
                            : Icons.search_rounded,
                        key: ValueKey(_isSearching),
                        size: 20,
                        color: context.colors.primary,
                      ),
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded, size: 18),
                            onPressed: () {
                              _searchController.clear();
                              _searchFocusNode.unfocus();
                              setState(() {
                                _isSearching = false;
                              });
                              context.read<VarietyBloc>().add(
                                LoadVarietiesBySpeciesEvent(
                                  widget.species.id,
                                  lang: lang,
                                ),
                              );
                            },
                          )
                        : null,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                  ),
                  onChanged: (query) {
                    setState(() {
                      _isSearching = query.trim().isNotEmpty;
                    });
                    if (query.trim().isEmpty) {
                      context.read<VarietyBloc>().add(
                        LoadVarietiesBySpeciesEvent(
                          widget.species.id,
                          lang: lang,
                        ),
                      );
                    } else {
                      context.read<VarietyBloc>().add(
                        SearchVarietiesEvent(query.trim(), lang: lang),
                      );
                    }
                  },
                ),
              ),

              Expanded(
                child: BlocBuilder<VarietyBloc, VarietyState>(
                  builder: (context, state) {
                    if (state is VarietyLoading) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: context.colors.primary,
                        ),
                      );
                    }

                    if (state is VarietyError) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: context.colors.error.withValues(
                                    alpha: 0.08,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.error_outline_rounded,
                                  size: 32,
                                  color: context.colors.error,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                state.message,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: context.colors.error,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    if (state is VarietyLoaded) {
                      final varieties = state.isSearch
                          ? state.varieties
                                .where((v) => v.speciesId == widget.species.id)
                                .toList()
                          : state.varieties;

                      if (varieties.isEmpty) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 72,
                                  height: 72,
                                  decoration: BoxDecoration(
                                    color: context.colors.onSurfaceVariant
                                        .withValues(alpha: 0.08),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.eco_rounded,
                                    size: 36,
                                    color: context.colors.onSurfaceVariant
                                        .withValues(alpha: 0.4),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  AppStrings.noVarietiesMatchSearch(lang),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: context.colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      return ListView.builder(
                        padding: const EdgeInsets.only(top: 2, bottom: 20),
                        itemCount: varieties.length,
                        itemBuilder: (context, index) {
                          final variety = varieties[index];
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
                              HapticFeedback.lightImpact();
                              context.read<VarietyBloc>().add(
                                ToggleVarietyFavoriteEvent(variety.id),
                              );
                              context.read<FavoritesBloc>().add(
                                ToggleFavoriteStatusEvent(variety.id),
                              );
                            },
                          );
                        },
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
