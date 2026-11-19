import '../widgets/theme_selector_button.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/models/variety_model.dart';
import '../../../domain/models/species_model.dart';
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

// Codex (OpenAI) helped redesign the catalog landing screen and grid.
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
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
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 29,
                  height: 29,
                  decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.eco_rounded,
                    size: 19,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(width: 8),
                const Flexible(
                  child: Text(
                    'FrutiDex',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 23,
                      letterSpacing: -1.25,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
            actions: const [
              ThemeSelectorButton(),
              LanguageSelectorButton(),
              SizedBox(width: 8),
              CountrySelectorButton(),
              SizedBox(width: 12),
            ],
          ),
          body: Column(
            children: [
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
                        _isSearching
                            ? Icons.manage_search_rounded
                            : Icons.search_rounded,
                        key: ValueKey(_isSearching),
                        color: context.colors.primary,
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
                      context.read<VarietyBloc>().add(
                        SearchVarietiesEvent(query.trim(), lang: lang),
                      );
                    }
                  },
                ),
              ),

              if (_isSearching)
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
                            message: AppStrings.noVarietiesFound(
                              lang,
                              state.searchQuery ?? '',
                            ),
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
              else
                Expanded(
                  child: BlocBuilder<SpeciesBloc, SpeciesState>(
                    builder: (context, state) {
                      if (state is SpeciesLoading) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: context.colors.primary,
                          ),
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
                            context.read<SpeciesBloc>().add(
                              LoadSpeciesEvent(lang: lang),
                            );
                          },
                          color: context.colors.primary,
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              final items = state.species;
                              final scale =
                                  MediaQuery.textScalerOf(context).scale(16) /
                                  16;
                              final columns =
                                  scale > 1.5 || constraints.maxWidth < 315
                                  ? 1
                                  : (constraints.maxWidth / 174).floor().clamp(
                                      2,
                                      5,
                                    );
                              return CustomScrollView(
                                physics: const AlwaysScrollableScrollPhysics(),
                                slivers: [
                                  if (items.isNotEmpty)
                                    SliverPadding(
                                      padding: const EdgeInsets.fromLTRB(
                                        16,
                                        6,
                                        16,
                                        0,
                                      ),
                                      sliver: SliverToBoxAdapter(
                                        child: SpeciesCardLarge(
                                          species: items.first,
                                          featured: true,
                                          onTap: () =>
                                              _openSpecies(items.first),
                                        ),
                                      ),
                                    ),
                                  SliverToBoxAdapter(
                                    child: Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        18,
                                        22,
                                        18,
                                        12,
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              lang == 'en'
                                                  ? 'Explore species'
                                                  : 'Explorar especies',
                                              style: TextStyle(
                                                fontSize: 25,
                                                fontWeight: FontWeight.w900,
                                                letterSpacing: -1.15,
                                                color: context.colors.onSurface,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            AppStrings.speciesCount(
                                              lang,
                                              items.length,
                                            ),
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: context
                                                  .colors
                                                  .onSurfaceVariant,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SliverPadding(
                                    padding: const EdgeInsets.fromLTRB(
                                      16,
                                      0,
                                      16,
                                      22,
                                    ),
                                    sliver: SliverGrid(
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: columns,
                                            crossAxisSpacing: 12,
                                            mainAxisSpacing: 12,
                                            mainAxisExtent:
                                                192 +
                                                (scale - 1).clamp(0.0, 3.0) *
                                                    74,
                                          ),
                                      delegate: SliverChildBuilderDelegate(
                                        (context, index) {
                                          final species = items[index + 1];
                                          return SpeciesCardLarge(
                                            species: species,
                                            onTap: () => _openSpecies(species),
                                          );
                                        },
                                        childCount: items.isEmpty
                                            ? 0
                                            : items.length - 1,
                                      ),
                                    ),
                                  ),
                                ],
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

  void _openSpecies(SpeciesModel species) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SpeciesVarietiesScreen(species: species),
      ),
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
                color:
                    (isError
                            ? context.colors.error
                            : context.colors.onSurfaceVariant)
                        .withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 36,
                color:
                    (isError
                            ? context.colors.error
                            : context.colors.onSurfaceVariant)
                        .withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isError
                    ? context.colors.error
                    : context.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
