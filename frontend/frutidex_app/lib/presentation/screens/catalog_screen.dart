import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/models/variety_model.dart';
import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/language/language_cubit.dart';
import '../bloc/species/species_bloc.dart';
import '../bloc/variety/variety_bloc.dart';
import '../widgets/country_selector_sheet.dart';
import '../widgets/language_selector_button.dart';
import '../widgets/species_card_large.dart';
import '../widgets/variety_card.dart';
import 'species_varieties_screen.dart';
import 'variety_detail_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, String>(
      builder: (context, lang) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('FrutiDex'),
            actions: const [
              LanguageSelectorButton(),
              SizedBox(width: 8),
              CountrySelectorButton(),
              SizedBox(width: 12),
            ],
          ),
          body: Column(
            children: [
              // 1. Barra de Búsqueda Global
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: AppStrings.searchCatalogHint(lang),
                    prefixIcon: const Icon(Icons.search, color: AppColors.primary),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _isSearching = false;
                              });
                            },
                          )
                        : null,
                  ),
                  onChanged: (query) {
                    setState(() {
                      _isSearching = query.trim().isNotEmpty;
                    });
                    if (_isSearching) {
                      context.read<VarietyBloc>().add(SearchVarietiesEvent(query.trim(), lang: lang));
                    }
                  },
                ),
              ),

              // 2. Si el usuario está buscando: mostrar resultados de variedades
              if (_isSearching)
                Expanded(
                  child: BlocBuilder<VarietyBloc, VarietyState>(
                    builder: (context, state) {
                      if (state is VarietyLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (state is VarietyError) {
                        return Center(
                          child: Text(
                            state.message,
                            style: const TextStyle(color: AppColors.error),
                          ),
                        );
                      }

                      if (state is VarietyLoaded) {
                        if (state.varieties.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.search_off,
                                  size: 56,
                                  color: AppColors.textSecondary.withValues(alpha: 0.4),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  AppStrings.noVarietiesFound(lang, state.searchQuery ?? ''),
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
                          itemCount: state.varieties.length,
                          itemBuilder: (context, index) {
                            final variety = state.varieties[index];
                            return VarietyCard(
                              variety: variety,
                              onTap: () => _navigateToDetail(variety),
                              onToggleFavorite: () => _toggleFavorite(variety),
                            );
                          },
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                )
              // 3. Menú principal de Especies en grande
              else
                Expanded(
                  child: BlocBuilder<SpeciesBloc, SpeciesState>(
                    builder: (context, state) {
                      if (state is SpeciesLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (state is SpeciesError) {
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

                      if (state is SpeciesLoaded) {
                        return RefreshIndicator(
                          onRefresh: () async {
                            context.read<SpeciesBloc>().add(LoadSpeciesEvent(lang: lang));
                          },
                          child: ListView(
                            padding: const EdgeInsets.only(bottom: 24),
                            children: [
                              // Banner introductorio
                              Padding(
                                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                                child: Row(
                                  children: [
                                    const Icon(Icons.category_outlined, size: 18, color: AppColors.primary),
                                    const SizedBox(width: 8),
                                    Text(
                                      AppStrings.commercialFruitSpecies(lang),
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                            fontWeight: FontWeight.w800,
                                            color: AppColors.textPrimary,
                                          ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      AppStrings.speciesCount(lang, state.species.length),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Tarjetas grandes de cada especie
                              ...state.species.map((specie) {
                                return SpeciesCardLarge(
                                  species: specie,
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => SpeciesVarietiesScreen(species: specie),
                                      ),
                                    );
                                  },
                                );
                              }),
                            ],
                          ),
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

  void _navigateToDetail(VarietyModel variety) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => VarietyDetailScreen(initialVariety: variety),
      ),
    );
  }

  void _toggleFavorite(VarietyModel variety) {
    context.read<VarietyBloc>().add(ToggleVarietyFavoriteEvent(variety.id));
    context.read<FavoritesBloc>().add(ToggleFavoriteStatusEvent(variety.id));
  }
}
