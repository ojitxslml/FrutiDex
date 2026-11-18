import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/country_data.dart';
import '../../../core/theme/app_theme.dart';
import '../bloc/country/country_cubit.dart';
import '../bloc/harvest_calendar/harvest_calendar_bloc.dart';
import '../bloc/language/language_cubit.dart';

class CountrySelectorButton extends StatelessWidget {
  const CountrySelectorButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, String>(
      builder: (context, lang) {
        return BlocBuilder<CountryCubit, CountryInfo>(
          builder: (context, currentCountry) {
            return Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  HapticFeedback.selectionClick();
                  showCountrySelectorSheet(context);
                },
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.20),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        currentCountry.flag,
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        currentCountry.getName(lang),
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 2),
                      const Icon(
                        Icons.arrow_drop_down_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

void showCountrySelectorSheet(BuildContext context) {
  final currentCountry = context.read<CountryCubit>().state;
  final lang = context.read<LanguageCubit>().state;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
    ),
    builder: (modalContext) {
      return _CountryPickerModal(
        initialCountry: currentCountry,
        lang: lang,
        onSelect: (selected) {
          HapticFeedback.selectionClick();
          context.read<CountryCubit>().selectCountry(selected);
          context.read<HarvestCalendarBloc>().add(
                ChangeCountryEvent(
                  selected.nameEs,
                  defaultHemisphere: selected.defaultHemisphere,
                  lang: lang,
                ),
              );
          Navigator.of(modalContext).pop();
        },
      );
    },
  );
}

class _CountryPickerModal extends StatefulWidget {
  final CountryInfo initialCountry;
  final String lang;
  final ValueChanged<CountryInfo> onSelect;

  const _CountryPickerModal({
    required this.initialCountry,
    required this.lang,
    required this.onSelect,
  });

  @override
  State<_CountryPickerModal> createState() => _CountryPickerModalState();
}

class _CountryPickerModalState extends State<_CountryPickerModal> {
  final TextEditingController _searchController = TextEditingController();
  bool _onlyWithData = true;
  late List<CountryInfo> _filteredCountries;

  @override
  void initState() {
    super.initState();
    _filteredCountries = CountryInfo.supportedCountries.where((c) => c.hasCommercialData).toList();
    _searchController.addListener(_filter);
  }

  void _filter() {
    final query = _searchController.text.trim().toLowerCase();
    setState(() {
      final baseList = _onlyWithData
          ? CountryInfo.supportedCountries.where((c) => c.hasCommercialData).toList()
          : CountryInfo.supportedCountries;

      if (query.isEmpty) {
        _filteredCountries = baseList;
      } else {
        _filteredCountries = baseList.where((c) {
          return c.getName(widget.lang).toLowerCase().contains(query) ||
              c.nameEs.toLowerCase().contains(query) ||
              c.nameEn.toLowerCase().contains(query) ||
              c.code.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSpanish = widget.lang == 'es';
    final title = isSpanish ? 'Selecciona tu país de cultivo' : 'Select your growing country';
    final subtitle = isSpanish
        ? 'El calendario y las regiones productivas se adaptarán a la temporada de este país.'
        : 'The harvest calendar and regions will adapt to this country\'s season.';
    final searchHint = isSpanish ? 'Buscar país o código (ej. Chile, ES, US)...' : 'Search country or code (e.g. Chile, ES, US)...';

    return SafeArea(
      child: Container(
        height: MediaQuery.of(context).size.height * 0.82,
        padding: const EdgeInsets.only(top: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pill drag handle
            Center(
              child: Container(
                width: 44,
                height: 4.5,
                decoration: BoxDecoration(
                  color: AppColors.divider.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.public_rounded, color: AppColors.primary, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  height: 1.35,
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Filtros de categoría de países (Activos vs Todos)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  ChoiceChip(
                    label: Text(
                      isSpanish ? 'Productores Activos (19)' : 'Active Producers (19)',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: _onlyWithData ? FontWeight.w800 : FontWeight.w500,
                      ),
                    ),
                    selected: _onlyWithData,
                    onSelected: (val) {
                      HapticFeedback.selectionClick();
                      setState(() {
                        _onlyWithData = true;
                        _filter();
                      });
                    },
                    selectedColor: AppColors.primary.withValues(alpha: 0.15),
                    labelStyle: TextStyle(
                      color: _onlyWithData ? AppColors.primary : AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text(
                      isSpanish ? 'Todos (Red FAO)' : 'All Countries (FAO)',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: !_onlyWithData ? FontWeight.w800 : FontWeight.w500,
                      ),
                    ),
                    selected: !_onlyWithData,
                    onSelected: (val) {
                      HapticFeedback.selectionClick();
                      setState(() {
                        _onlyWithData = false;
                        _filter();
                      });
                    },
                    selectedColor: AppColors.primary.withValues(alpha: 0.15),
                    labelStyle: TextStyle(
                      color: !_onlyWithData ? AppColors.primary : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Buscador de países
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: searchHint,
                  hintStyle: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
                  prefixIcon: const Icon(Icons.search_rounded, color: AppColors.primary),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded, size: 20),
                          onPressed: () => _searchController.clear(),
                        )
                      : null,
                  filled: true,
                  fillColor: AppColors.background,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Divider(height: 0.5),

            // Lista filtrada
            Expanded(
              child: _filteredCountries.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.public_off_rounded, size: 48, color: AppColors.textSecondary.withValues(alpha: 0.3)),
                          const SizedBox(height: 12),
                          Text(
                            isSpanish ? 'No se encontraron países' : 'No countries found',
                            style: const TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _filteredCountries.length,
                      itemBuilder: (context, index) {
                        final country = _filteredCountries[index];
                        final isSelected = country.code == widget.initialCountry.code;
                        final localizedName = country.getName(widget.lang);
                        final hemisphereText = country.defaultHemisphere == 1
                            ? (isSpanish ? 'Hemisferio Sur' : 'Southern Hemisphere')
                            : (isSpanish ? 'Hemisferio Norte' : 'Northern Hemisphere');

                        final subtitleText = country.hasCommercialData
                            ? '${country.code} • $hemisphereText • ${country.mainRegion ?? ""}'
                            : '${country.code} • $hemisphereText • Red FAO';

                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary.withValues(alpha: 0.08) : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: Container(
                              width: 40,
                              height: 40,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.surfaceVariant.withValues(alpha: 0.4),
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                country.flag,
                                style: const TextStyle(fontSize: 22),
                              ),
                            ),
                            title: Text(
                              localizedName,
                              style: TextStyle(
                                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                                color: isSelected ? AppColors.primary : AppColors.textPrimary,
                              ),
                            ),
                            subtitle: Text(
                              subtitleText,
                              style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (country.hasCommercialData)
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? AppColors.primary.withValues(alpha: 0.15)
                                          : AppColors.primary.withValues(alpha: 0.08),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      '${country.activeVarieties} var.',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: isSelected ? AppColors.primaryDark : AppColors.primary,
                                      ),
                                    ),
                                  ),
                                if (isSelected) ...[
                                  const SizedBox(width: 8),
                                  const Icon(Icons.check_circle_rounded, color: AppColors.primary, size: 22),
                                ],
                              ],
                            ),
                            onTap: () => widget.onSelect(country),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
