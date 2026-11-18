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

class _CatalogScreenState extends State<CatalogScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  bool _isSearching = false;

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
              // 1. Search Bar
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  controller: _searchController,
                  focusNode: _searchFocusNode,
                  decoration: InputDecoration(
                    hintText: AppStrings.searchCatalogHint(lang),
                    prefixIcon: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        _isSearching ? Icons.manage_search_rounded : Icons.search_rounded,
                        key: ValueKey(_isSearching),
                        color: AppColors.primary,
                      ),
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded, size: 20),
                            onPressed: () {
                              _searchController.clear();
                              _searchFocusNode.unfocus();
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

              // 2. Search results or species catalog
              if (_isSearching)
                Expanded(
                  child: BlocBuilder<VarietyBloc, VarietyState>(
                    builder: (context, state) {
                      if (state is VarietyLoading) {
                        return const Center(
                          child: CircularProgressIndicator(color: AppColors.primary),
                        );
                      }

                      if (state is VarietyError) {
                        return _EmptyState(
                          icon: Icons.error_outline_rounded,
                          message: state.message,
                          isError: true,
                        );
                      }

                      if (state is VarietyLoaded) {
                        if (state.varieties.isEmpty) {
                          return _EmptyState(
                            icon: Icons.search_off_rounded,
                            message: AppStrings.noVarietiesFound(lang, state.searchQuery ?? ''),
                          );
                        }

                        return ListView.builder(
                          padding: const EdgeInsets.only(bottom: 16),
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
              // 3. Main species catalog
              else
                Expanded(
                  child: BlocBuilder<SpeciesBloc, SpeciesState>(
                    builder: (context, state) {
                      if (state is SpeciesLoading) {
                        return const Center(
                          child: CircularProgressIndicator(color: AppColors.primary),
                        );
                      }

                      if (state is SpeciesError) {
                        return _EmptyState(
                          icon: Icons.error_outline_rounded,
                          message: state.message,
                          isError: true,
                        );
                      }

                      if (state is SpeciesLoaded) {
                        return RefreshIndicator(
                          onRefresh: () async {
                            context.read<SpeciesBloc>().add(LoadSpeciesEvent(lang: lang));
                          },
                          color: AppColors.primary,
                          child: ListView.builder(
                            padding: const EdgeInsets.only(bottom: 24, top: 4),
                            itemCount: state.species.length + 1, // +1 for header
                            itemBuilder: (context, index) {
                              if (index == 0) {
                                // Header
                                return Padding(
                                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 28,
                                        height: 28,
                                        decoration: BoxDecoration(
                                          color: AppColors.primary.withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: const Icon(Icons.category_rounded, size: 16, color: AppColors.primary),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        AppStrings.commercialFruitSpecies(lang),
                                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                      const Spacer(),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: AppColors.primary.withValues(alpha: 0.08),
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Text(
                                          AppStrings.speciesCount(lang, state.species.length),
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.primary,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }

                              final specie = state.species[index - 1];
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
                            },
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

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  final bool isError;

  const _EmptyState({
    required this.icon,
    required this.message,
    this.isError = false,
  });

  @override
  Widget build(BuildContext context) {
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
                color: (isError ? AppColors.error : AppColors.textSecondary).withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 36,
                color: (isError ? AppColors.error : AppColors.textSecondary).withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isError ? AppColors.error : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
