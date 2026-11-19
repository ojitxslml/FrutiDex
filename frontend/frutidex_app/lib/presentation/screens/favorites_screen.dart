import '../widgets/theme_selector_button.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/language/language_cubit.dart';
import '../bloc/variety/variety_bloc.dart';
import '../widgets/country_selector_sheet.dart';
import '../widgets/language_selector_button.dart';
import '../widgets/variety_card.dart';
import 'variety_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, String>(
      builder: (context, lang) {
        return Scaffold(
          appBar: AppBar(
            title: Text(AppStrings.myFavoritesTitle(lang)),
            actions: const [
              ThemeSelectorButton(),
              LanguageSelectorButton(),
              SizedBox(width: 8),
              CountrySelectorButton(),
              SizedBox(width: 12),
            ],
          ),
          body: BlocBuilder<FavoritesBloc, FavoritesState>(
            builder: (context, state) {
              if (state is FavoritesLoading) {
                return Center(
                  child: CircularProgressIndicator(
                    color: context.colors.primary,
                  ),
                );
              }

              if (state is FavoritesError) {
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

              if (state is FavoritesLoaded) {
                if (state.favorites.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(40),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 88,
                            height: 88,
                            decoration: BoxDecoration(
                              color: Colors.red.withValues(alpha: 0.06),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.favorite_outline_rounded,
                              size: 44,
                              color: Colors.red.withValues(alpha: 0.3),
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            AppStrings.noFavoritesSaved(lang),
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18,
                                ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            AppStrings.noFavoritesDescription(lang),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: context.colors.onSurfaceVariant,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                      child: Row(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: Colors.red.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.favorite_rounded,
                              size: 16,
                              color: Colors.red.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            lang == 'es'
                                ? '${state.favorites.length} variedad${state.favorites.length == 1 ? '' : 'es'} guardada${state.favorites.length == 1 ? '' : 's'}'
                                : '${state.favorites.length} saved variet${state.favorites.length == 1 ? 'y' : 'ies'}',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: context.colors.onSurfaceVariant,
                                ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.only(top: 4, bottom: 24),
                        itemCount: state.favorites.length,
                        itemBuilder: (context, index) {
                          final variety = state.favorites[index];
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
                              context.read<FavoritesBloc>().add(
                                ToggleFavoriteStatusEvent(variety.id),
                              );
                              context.read<VarietyBloc>().add(
                                ToggleVarietyFavoriteEvent(variety.id),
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
