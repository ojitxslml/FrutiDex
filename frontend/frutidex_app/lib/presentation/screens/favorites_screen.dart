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
              LanguageSelectorButton(),
              SizedBox(width: 8),
              CountrySelectorButton(),
              SizedBox(width: 12),
            ],
          ),
          body: BlocBuilder<FavoritesBloc, FavoritesState>(
            builder: (context, state) {
              if (state is FavoritesLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is FavoritesError) {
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

              if (state is FavoritesLoaded) {
                if (state.favorites.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.favorite_border,
                            size: 64,
                            color: AppColors.textSecondary.withValues(alpha: 0.4),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            AppStrings.noFavoritesSaved(lang),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            AppStrings.noFavoritesDescription(lang),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: state.favorites.length,
                  itemBuilder: (context, index) {
                    final variety = state.favorites[index];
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
                        context.read<FavoritesBloc>().add(
                              ToggleFavoriteStatusEvent(variety.id),
                            );
                        context.read<VarietyBloc>().add(
                              ToggleVarietyFavoriteEvent(variety.id),
                            );
                      },
                    );
                  },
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
