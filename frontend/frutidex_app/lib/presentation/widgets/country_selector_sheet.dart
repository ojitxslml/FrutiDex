import 'package:flutter/material.dart';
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
            return InkWell(
              onTap: () => showCountrySelectorSheet(context),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white30),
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
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.arrow_drop_down,
                      color: Colors.white,
                      size: 18,
                    ),
                  ],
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
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (modalContext) {
      return _CountryPickerModal(
        initialCountry: currentCountry,
        lang: lang,
        onSelect: (selected) {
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
        height: MediaQuery.of(context).size.height * 0.78,
        padding: const EdgeInsets.only(top: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Barra superior
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.divider,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Icon(Icons.public, color: AppColors.primary, size: 26),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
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
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Filtros de categoría de países (Activos vs Todos)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  ChoiceChip(
                    label: Text(
                      isSpanish ? 'Productores Activos (19)' : 'Active Producers (19)',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: _onlyWithData ? FontWeight.w800 : FontWeight.w500,
                      ),
                    ),
                    selected: _onlyWithData,
                    onSelected: (val) {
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
                        fontSize: 11.5,
                        fontWeight: !_onlyWithData ? FontWeight.w800 : FontWeight.w500,
                      ),
                    ),
                    selected: !_onlyWithData,
                    onSelected: (val) {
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
            const SizedBox(height: 10),

            // Buscador de países
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: searchHint,
                  hintStyle: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
                  prefixIcon: const Icon(Icons.search, color: AppColors.primary),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () => _searchController.clear(),
                        )
                      : null,
                  filled: true,
                  fillColor: AppColors.background,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Divider(height: 1),

            // Lista filtrada
            Expanded(
              child: _filteredCountries.isEmpty
                  ? Center(
                      child: Text(
                        isSpanish ? 'No se encontraron países' : 'No countries found',
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _filteredCountries.length,
                      itemBuilder: (context, index) {
                        final country = _filteredCountries[index];
                        final isSelected = country.code == widget.initialCountry.code;
                        final localizedName = country.getName(widget.lang);
                        final hemisphereText = country.defaultHemisphere == 1
                            ? (isSpanish ? 'Hemisferio Sur (Nov - Abr)' : 'Southern Hemisphere (Nov - Apr)')
                            : (isSpanish ? 'Hemisferio Norte (May - Oct)' : 'Northern Hemisphere (May - Oct)');

                        final subtitleText = country.hasCommercialData
                            ? '${country.code} • $hemisphereText • ${country.mainRegion ?? ""}'
                            : '${country.code} • $hemisphereText • Red FAO (sin variedades)';

                        return ListTile(
                          leading: Text(
                            country.flag,
                            style: const TextStyle(fontSize: 26),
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
                            style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (country.hasCommercialData)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '${country.activeVarieties} var.',
                                    style: const TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              if (isSelected) ...[
                                const SizedBox(width: 8),
                                const Icon(Icons.check_circle, color: AppColors.primary),
                              ],
                            ],
                          ),
                          onTap: () => widget.onSelect(country),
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
