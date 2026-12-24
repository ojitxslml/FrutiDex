import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/country_data.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/models/variety_model.dart';
import '../../../domain/repositories/catalog_repository.dart';
import '../bloc/country/country_cubit.dart';
import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/language/language_cubit.dart';
import '../bloc/variety/variety_bloc.dart';
import '../widgets/catalog_image.dart';
import '../widgets/country_selector_sheet.dart';
import '../widgets/country_flag.dart';
import '../widgets/language_selector_button.dart';
import '../widgets/metric_gauge.dart';

// Codex (OpenAI) helped reorganize the variety details and the favorite button.
class VarietyDetailScreen extends StatefulWidget {
  final VarietyModel initialVariety;

  const VarietyDetailScreen({super.key, required this.initialVariety});

  @override
  State<VarietyDetailScreen> createState() => _VarietyDetailScreenState();
}

class _VarietyDetailScreenState extends State<VarietyDetailScreen> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.initialVariety.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, String>(
      builder: (context, lang) {
        return FutureBuilder<VarietyModel?>(
          future: RepositoryProvider.of<CatalogRepository>(context)
              .getVarietyById(widget.initialVariety.id, lang: lang),
          builder: (context, snapshot) {
            final variety = snapshot.data ?? widget.initialVariety;
            final swatchColor = _parseHexColor(variety.hexColorSample);

            return Scaffold(
              body: CustomScrollView(
                slivers: [
                  SliverAppBar(
                    expandedHeight: 280,
                    pinned: true,
                    backgroundColor: swatchColor,
                    foregroundColor: Colors.white,
                    stretch: true,
                    actions: [
                      const LanguageSelectorButton(),
                      const SizedBox(width: 6),
                      const CountrySelectorButton(),
                      IconButton(
                        tooltip: _isFavorite
                            ? AppStrings.removeFromFavorites(lang)
                            : AppStrings.addToFavorites(lang),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black45,
                        ),
                        icon: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          transitionBuilder: (child, animation) =>
                              ScaleTransition(scale: animation, child: child),
                          child: Icon(
                            _isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_outline_rounded,
                            key: ValueKey(_isFavorite),
                            color: _isFavorite
                                ? Colors.redAccent
                                : Colors.white,
                          ),
                        ),
                        onPressed: () => _handleToggleFavorite(variety, lang),
                      ),
                      const SizedBox(width: 8),
                    ],
                    flexibleSpace: FlexibleSpaceBar(
                      title: Text(
                        variety.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          fontSize: 18,
                          shadows: [
                            Shadow(color: Colors.black54, blurRadius: 8),
                          ],
                        ),
                      ),
                      background: Stack(
                        fit: StackFit.expand,
                        children: [
                          Hero(
                            tag: 'variety_img_${variety.id}',
                            child: CatalogImage(
                              id: variety.id,
                              initialUrl: variety.imageUrl,
                              builder: (url) => url != null && url.isNotEmpty
                                  ? CachedNetworkImage(
                                      imageUrl: url,
                                      fit: BoxFit.cover,
                                      memCacheWidth: 600,
                                      memCacheHeight: 400,
                                      errorWidget: (context, url, error) =>
                                          Container(color: swatchColor),
                                    )
                                  : DecoratedBox(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            swatchColor,
                                            swatchColor.withValues(alpha: 0.7),
                                          ],
                                        ),
                                      ),
                                    ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                stops: const [0.0, 0.5, 1.0],
                                colors: [
                                  Colors.transparent,
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.75),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              if (variety.speciesCommonName != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: context.colors.primary.withValues(
                                      alpha: 0.08,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    variety.speciesCommonName!.toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.5,
                                      color: context.colors.primary,
                                    ),
                                  ),
                                ),
                              if (variety.breederOrigin != null)
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.location_on_rounded,
                                      size: 16,
                                      color: context.colors.secondary,
                                    ),
                                    const SizedBox(width: 4),
                                    Flexible(
                                      child: Text(
                                        AppStrings.localizeOrigin(
                                          variety.breederOrigin!,
                                          lang,
                                        ),
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color:
                                              context.colors.onSurfaceVariant,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          _SkinColorCard(
                            variety: variety,
                            swatchColor: swatchColor,
                            lang: lang,
                          ),
                          const SizedBox(height: 20),

                          _SectionTitle(
                            icon: Icons.science_rounded,
                            title: AppStrings.agronomicParameters(lang),
                          ),
                          const SizedBox(height: 12),

                          Row(
                            children: [
                              Expanded(
                                child: MetricGauge(
                                  title: AppStrings.solubleSolids(lang),
                                  valueText:
                                      variety.brixMin != null &&
                                          variety.brixMax != null
                                      ? '${variety.brixMin!.toStringAsFixed(0)} - ${variety.brixMax!.toStringAsFixed(0)}°'
                                      : 'N/A',
                                  progress: variety.brixMax != null
                                      ? (variety.brixMax! / 25.0)
                                      : 0.5,
                                  icon: Icons.water_drop_rounded,
                                  color: context.colors.secondary,
                                  subtitle: AppStrings.commercialBrixScale(
                                    lang,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: MetricGauge(
                                  title: AppStrings.standardCaliber(lang),
                                  valueText: variety.caliberStandard ?? 'N/A',
                                  progress: 0.8,
                                  icon: Icons.straighten_rounded,
                                  color: context.colors.primary,
                                  subtitle: AppStrings.equatorialDiameter(lang),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          if (variety.acidityLevel != null)
                            MetricGauge(
                              title: AppStrings.titratableAcidity(lang),
                              valueText:
                                  '${variety.acidityLevel!.toStringAsFixed(1)} g/L',
                              progress: (variety.acidityLevel! / 16.0).clamp(
                                0.0,
                                1.0,
                              ),
                              icon: Icons.science_rounded,
                              color: Colors.deepOrange,
                              subtitle: AppStrings.sugarAcidBalance(lang),
                            ),
                          const SizedBox(height: 24),

                          if (variety.description != null &&
                              variety.description!.isNotEmpty) ...[
                            _SectionTitle(
                              icon: Icons.description_rounded,
                              title: AppStrings.descriptionAndAgronomy(lang),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: context.colors.surface,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: context.colors.outlineVariant
                                      .withValues(alpha: 0.5),
                                ),
                              ),
                              child: Text(
                                variety.description!,
                                style: TextStyle(
                                  fontSize: 14,
                                  height: 1.6,
                                  color: context.colors.onSurface,
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                          ],

                          _HarvestSection(variety: variety, lang: lang),
                          const SizedBox(height: 40),
                        ],
                      ),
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

  void _handleToggleFavorite(VarietyModel variety, String lang) {
    HapticFeedback.mediumImpact();
    setState(() {
      _isFavorite = !_isFavorite;
    });

    context.read<VarietyBloc>().add(ToggleVarietyFavoriteEvent(variety.id));
    context.read<FavoritesBloc>().add(ToggleFavoriteStatusEvent(variety.id));

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              _isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_outline_rounded,
              color: Colors.white,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _isFavorite
                    ? AppStrings.addedToFavorites(lang, variety.name)
                    : AppStrings.removedFromFavorites(lang, variety.name),
              ),
            ),
          ],
        ),
        duration: const Duration(milliseconds: 1500),
      ),
    );
  }

  static Color _parseHexColor(String? hexString) {
    if (hexString == null || hexString.isEmpty) return AppColors.primary;
    final clean = hexString.replaceAll('#', '');
    if (clean.length == 6) {
      return Color(int.parse('FF$clean', radix: 16));
    }
    return AppColors.primary;
  }
}

class _SectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? leading;

  const _SectionTitle({required this.icon, required this.title, this.leading});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: context.colors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: leading ?? Icon(icon, size: 18, color: context.colors.primary),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: context.colors.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}

class _SkinColorCard extends StatelessWidget {
  final VarietyModel variety;
  final Color swatchColor;
  final String lang;

  const _SkinColorCard({
    required this.variety,
    required this.swatchColor,
    required this.lang,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: context.colors.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: swatchColor,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black12, width: 2),
              boxShadow: [
                BoxShadow(
                  color: swatchColor.withValues(alpha: 0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.skinColoration(lang),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  variety.skinColorDescription ??
                      AppStrings.typicalOfVariety(lang),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: context.colors.onSurface,
                  ),
                ),
              ],
            ),
          ),
          if (variety.hexColorSample != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: context.colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                variety.hexColorSample!,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _HarvestSection extends StatelessWidget {
  final VarietyModel variety;
  final String lang;

  const _HarvestSection({required this.variety, required this.lang});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountryCubit, CountryInfo>(
      builder: (context, currentCountry) {
        final countryWindows = variety.harvestWindows.where((hw) {
          return hw.country.toLowerCase() ==
                  currentCountry.nameEs.toLowerCase() ||
              hw.country.toLowerCase() == currentCountry.nameEn.toLowerCase() ||
              hw.country.toLowerCase() == currentCountry.code.toLowerCase();
        }).toList();

        final otherWindows = variety.harvestWindows.where((hw) {
          return hw.country.toLowerCase() !=
                  currentCountry.nameEs.toLowerCase() &&
              hw.country.toLowerCase() != currentCountry.nameEn.toLowerCase() &&
              hw.country.toLowerCase() != currentCountry.code.toLowerCase();
        }).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionTitle(
              icon: Icons.calendar_month_rounded,
              leading: CountryFlag(currentCountry.code, width: 23),
              title: AppStrings.harvestIn(lang, currentCountry.getName(lang)),
            ),
            const SizedBox(height: 12),

            if (countryWindows.isNotEmpty)
              ...countryWindows.map(
                (hw) => _HarvestWindowCard(hw: hw, lang: lang, isPrimary: true),
              )
            else
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: context.colors.surfaceContainerHighest.withValues(
                    alpha: 0.5,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: context.colors.onSurfaceVariant.withValues(
                          alpha: 0.08,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.info_outline_rounded,
                        color: context.colors.onSurfaceVariant,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        AppStrings.noHarvestRecordForCountry(
                          lang,
                          currentCountry.getName(lang),
                        ),
                        style: TextStyle(
                          fontSize: 13,
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            if (otherWindows.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text(
                AppStrings.productionOtherCountries(lang),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: context.colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              ...otherWindows.map(
                (hw) =>
                    _HarvestWindowCard(hw: hw, lang: lang, isPrimary: false),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _HarvestWindowCard extends StatelessWidget {
  final dynamic hw;
  final String lang;
  final bool isPrimary;

  const _HarvestWindowCard({
    required this.hw,
    required this.lang,
    required this.isPrimary,
  });

  @override
  Widget build(BuildContext context) {
    if (isPrimary) {
      return Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: context.colors.primary.withValues(alpha: 0.3),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: context.colors.primary.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: context.colors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.date_range_rounded,
                    color: context.colors.primary,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    hw.getFormattedMonths(lang),
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: context.colors.primary,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: context.colors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    AppStrings.weekTag(lang, hw.startWeek, hw.endWeek),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: context.colors.primary,
                    ),
                  ),
                ),
              ],
            ),
            if (hw.regionName != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  const SizedBox(width: 42),
                  Icon(
                    Icons.location_on_rounded,
                    size: 14,
                    color: context.colors.secondary,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      AppStrings.regionsLabel(lang, hw.regionName!),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      );
    } else {
      return Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: context.colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
        child: Row(
          children: [
            CountryFlag(hw.countryCode),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${hw.getLocalizedCountry(lang)}: ${hw.getFormattedMonths(lang)}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (hw.regionName != null)
                    Text(
                      hw.regionName!,
                      style: TextStyle(
                        fontSize: 11,
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: context.colors.onSurfaceVariant.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                AppStrings.weekTag(lang, hw.startWeek, hw.endWeek),
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}
