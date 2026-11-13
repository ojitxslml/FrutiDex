import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/country_data.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/models/variety_model.dart';
import '../bloc/country/country_cubit.dart';
import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/variety/variety_bloc.dart';
import '../widgets/country_selector_sheet.dart';
import '../widgets/metric_gauge.dart';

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
    final variety = widget.initialVariety;
    final swatchColor = _parseHexColor(variety.hexColorSample);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 1. App Bar expandible con foto y muestra de color
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            backgroundColor: swatchColor,
            foregroundColor: Colors.white,
            actions: [
              const CountrySelectorButton(),
              IconButton(
                icon: Icon(
                  _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: _isFavorite ? Colors.redAccent : Colors.white,
                ),
                onPressed: _handleToggleFavorite,
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                variety.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  shadows: [
                    Shadow(color: Colors.black54, blurRadius: 6),
                  ],
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  if (variety.imageUrl != null && variety.imageUrl!.isNotEmpty)
                    CachedNetworkImage(
                      imageUrl: variety.imageUrl!,
                      fit: BoxFit.cover,
                      memCacheWidth: 600,
                      memCacheHeight: 400,
                      errorWidget: (context, url, error) => Container(color: swatchColor),
                    )
                  else
                    Container(color: swatchColor),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. Contenido técnico
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Origen y Obtentor
                  if (variety.breederOrigin != null) ...[
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 16, color: AppColors.accent),
                        const SizedBox(width: 4),
                        Text(
                          variety.breederOrigin!,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],

                  // Color de piel
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: swatchColor,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black26, width: 2),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Coloración de epidermis',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              Text(
                                variety.skinColorDescription ?? 'Típico de la variedad',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (variety.hexColorSample != null)
                          Chip(
                            label: Text(
                              variety.hexColorSample!,
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                            ),
                            backgroundColor: AppColors.surfaceVariant,
                            padding: EdgeInsets.zero,
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Parámetros Técnicos Agronómicos
                  const Text(
                    'Parámetros Agronómicos',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      // Brix
                      Expanded(
                        child: MetricGauge(
                          title: 'Sólidos Solubles',
                          valueText: variety.brixMin != null && variety.brixMax != null
                              ? '${variety.brixMin!.toStringAsFixed(0)} - ${variety.brixMax!.toStringAsFixed(0)}°'
                              : 'N/A',
                          progress: variety.brixMax != null ? (variety.brixMax! / 25.0) : 0.5,
                          icon: Icons.water_drop,
                          color: AppColors.accent,
                          subtitle: 'Escala Brix comercial',
                        ),
                      ),
                      const SizedBox(width: 10),

                      // Calibre
                      Expanded(
                        child: MetricGauge(
                          title: 'Calibre Estándar',
                          valueText: variety.caliberStandard ?? 'N/A',
                          progress: 0.8,
                          icon: Icons.straighten,
                          color: AppColors.primary,
                          subtitle: 'Diámetro ecuatorial',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  if (variety.acidityLevel != null)
                    MetricGauge(
                      title: 'Acidez Titulable',
                      valueText: '${variety.acidityLevel!.toStringAsFixed(1)} g/L',
                      progress: (variety.acidityLevel! / 12.0),
                      icon: Icons.science,
                      color: Colors.deepOrange,
                      subtitle: 'Equilibrio organoléptico azúcar / acidez',
                    ),
                  const SizedBox(height: 20),

                  // Descripción Comercial
                  if (variety.description != null && variety.description!.isNotEmpty) ...[
                    const Text(
                      'Descripción y Manejo',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Text(
                        variety.description!,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // Ventana de Cosecha adaptada al País
                  BlocBuilder<CountryCubit, CountryInfo>(
                    builder: (context, currentCountry) {
                      final countryWindows = variety.harvestWindows
                          .where((hw) =>
                              hw.country.toLowerCase() ==
                              currentCountry.name.toLowerCase())
                          .toList();
                      final otherWindows = variety.harvestWindows
                          .where((hw) =>
                              hw.country.toLowerCase() !=
                              currentCountry.name.toLowerCase())
                          .toList();

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Cosecha en ${currentCountry.flag} ${currentCountry.name}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          if (countryWindows.isNotEmpty) ...[
                            ...countryWindows.map((hw) {
                              return Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: AppColors.primary, width: 1.5),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(Icons.date_range, color: AppColors.primary, size: 20),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            hw.formattedMonths,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w800,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                          decoration: BoxDecoration(
                                            color: AppColors.primary.withValues(alpha: 0.12),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            'Sem ${hw.startWeek}-${hw.endWeek}',
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    if (hw.regionName != null) ...[
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Icon(Icons.location_on, size: 16, color: AppColors.accent),
                                          const SizedBox(width: 6),
                                          Expanded(
                                            child: Text(
                                              'Regiones: ${hw.regionName!}',
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.textPrimary,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ],
                                ),
                              );
                            }),
                          ] else ...[
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceVariant.withValues(alpha: 0.5),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.info_outline, color: AppColors.textSecondary),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'No hay registro de cosecha comercial de esta variedad para ${currentCountry.name}.',
                                      style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],

                          if (otherWindows.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            const Text(
                              'Producción en otros países:',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            ...otherWindows.map((hw) {
                              return Card(
                                margin: const EdgeInsets.only(bottom: 6),
                                child: ListTile(
                                  dense: true,
                                  leading: Text(hw.countryFlag, style: const TextStyle(fontSize: 20)),
                                  title: Text(
                                    '${hw.country}: ${hw.formattedMonths} (Sem ${hw.startWeek}-${hw.endWeek})',
                                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                                  ),
                                  subtitle: hw.regionName != null
                                      ? Text(hw.regionName!, style: const TextStyle(fontSize: 11))
                                      : null,
                                ),
                              );
                            }),
                          ],
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: _isFavorite ? Colors.red : AppColors.primary,
        icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border),
        label: Text(_isFavorite ? 'En Favoritos' : 'Agregar a Favoritos'),
        onPressed: _handleToggleFavorite,
      ),
    );
  }

  void _handleToggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });

    context.read<VarietyBloc>().add(
          ToggleVarietyFavoriteEvent(widget.initialVariety.id),
        );
    context.read<FavoritesBloc>().add(
          ToggleFavoriteStatusEvent(widget.initialVariety.id),
        );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isFavorite
              ? 'Se agregó "${widget.initialVariety.name}" a tus favoritos.'
              : 'Se quitó "${widget.initialVariety.name}" de tus favoritos.',
        ),
        duration: const Duration(seconds: 1),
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
