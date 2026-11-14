import 'package:flutter/material.dart';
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
import '../widgets/language_selector_button.dart';
import '../widgets/variety_card.dart';
import 'variety_detail_screen.dart';

class SpeciesVarietiesScreen extends StatefulWidget {
  final SpeciesModel species;

  const SpeciesVarietiesScreen({super.key, required this.species});

  @override
  State<SpeciesVarietiesScreen> createState() => _SpeciesVarietiesScreenState();
}

class _SpeciesVarietiesScreenState extends State<SpeciesVarietiesScreen> {
  final TextEditingController _searchController = TextEditingController();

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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, String>(
      builder: (context, lang) {
        // Obtener el nombre traducido de la especie si SpeciesBloc ya lo tiene en el idioma activo
        final speciesState = context.watch<SpeciesBloc>().state;
        String currentSpeciesName = widget.species.commonName;
        if (speciesState is SpeciesLoaded) {
          final matched = speciesState.species.where((s) => s.id == widget.species.id);
          if (matched.isNotEmpty) {
            currentSpeciesName = matched.first.commonName;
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
              // 1. Encabezado de la especie
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                color: AppColors.surface,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                currentSpeciesName,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              if (widget.species.scientificName != null) ...[
                                const SizedBox(width: 8),
                                Text(
                                  '(${widget.species.scientificName!})',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontStyle: FontStyle.italic,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          BlocBuilder<CountryCubit, CountryInfo>(
                            builder: (context, country) {
                              return Text(
                                AppStrings.calibratedForCountry(lang, country.flag, country.getName(lang)),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.accent,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),

              // 2. Buscador de variedades
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: AppStrings.searchSpeciesVarietiesHint(lang, currentSpeciesName),
                    prefixIcon: const Icon(Icons.search, size: 20, color: AppColors.primary),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 18),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                              context.read<VarietyBloc>().add(
                                    LoadVarietiesBySpeciesEvent(widget.species.id, lang: lang),
                                  );
                            },
                          )
                        : null,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  ),
                  onChanged: (query) {
                    setState(() {});
                    if (query.trim().isEmpty) {
                      context.read<VarietyBloc>().add(
                            LoadVarietiesBySpeciesEvent(widget.species.id, lang: lang),
                          );
                    } else {
                      context.read<VarietyBloc>().add(SearchVarietiesEvent(query.trim(), lang: lang));
                    }
                  },
                ),
              ),

              // 3. Lista de Variedades
              Expanded(
                child: BlocBuilder<VarietyBloc, VarietyState>(
                  builder: (context, state) {
                    if (state is VarietyLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is VarietyError) {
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

                    if (state is VarietyLoaded) {
                      // Si estamos buscando, filtrar las que pertenezcan a esta especie
                      final varieties = state.isSearch
                          ? state.varieties
                              .where((v) => v.speciesId == widget.species.id)
                              .toList()
                          : state.varieties;

                      if (varieties.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.eco,
                                size: 56,
                                color: AppColors.textSecondary.withValues(alpha: 0.4),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                AppStrings.noVarietiesMatchSearch(lang),
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      return ListView.builder(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        itemCount: varieties.length,
                        itemBuilder: (context, index) {
                          final variety = varieties[index];
                          return VarietyCard(
                            variety: variety,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => VarietyDetailScreen(initialVariety: variety),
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
