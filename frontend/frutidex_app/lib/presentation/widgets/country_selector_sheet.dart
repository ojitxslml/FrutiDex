import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/country_data.dart';
import '../../../core/theme/app_theme.dart';
import '../bloc/country/country_cubit.dart';
import '../bloc/harvest_calendar/harvest_calendar_bloc.dart';
import '../bloc/language/language_cubit.dart';
import 'country_flag.dart';

// Codex (OpenAI) helped design the country picker with search and filters.
class CountrySelectorButton extends StatelessWidget {
  const CountrySelectorButton({super.key});
  @override
  Widget build(BuildContext context) {
    final country = context.watch<CountryCubit>().state;
    final lang = context.watch<LanguageCubit>().state;
    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: context.colors.surfaceContainerHighest,
        foregroundColor: context.colors.onSurface,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        minimumSize: const Size(48, 38),
      ),
      onPressed: () => showCountrySelectorSheet(context),
      child: Semantics(
        label: country.getName(lang),
        child: ExcludeSemantics(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CountryFlag(country.code, width: 22),
              const SizedBox(width: 6),
              Text(
                country.code,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              const Icon(Icons.expand_more_rounded, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> showCountrySelectorSheet(BuildContext context) async {
  final lang = context.read<LanguageCubit>().state;
  final selected = await showModalBottomSheet<CountryInfo>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: context.colors.surface,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
    ),
    builder: (sheetContext) => _CountryPickerModal(
      initialCountry: context.read<CountryCubit>().state,
      lang: lang,
    ),
  );
  if (selected == null || !context.mounted) return;
  HapticFeedback.selectionClick();
  context.read<CountryCubit>().selectCountry(selected);
  context.read<HarvestCalendarBloc>().add(
    ChangeCountryEvent(
      selected.nameEs,
      defaultHemisphere: selected.defaultHemisphere,
      lang: lang,
    ),
  );
}

class _CountryPickerModal extends StatefulWidget {
  final CountryInfo initialCountry;
  final String lang;
  const _CountryPickerModal({required this.initialCountry, required this.lang});
  @override
  State<_CountryPickerModal> createState() => _CountryPickerModalState();
}

class _CountryPickerModalState extends State<_CountryPickerModal> {
  bool _onlyActive = true;
  String _query = '';
  @override
  Widget build(BuildContext context) {
    final es = widget.lang == 'es';
    final active = CountryInfo.supportedCountries.where(
      (c) => c.hasCommercialData,
    );
    final countries = (_onlyActive ? active : CountryInfo.supportedCountries)
        .where(
          (c) => [
            c.nameEs,
            c.nameEn,
            c.code,
          ].any((name) => name.toLowerCase().contains(_query)),
        )
        .toList();
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * .72,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  es ? 'País de cultivo' : 'Growing country',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.2,
                    color: context.colors.onSurface,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
                child: TextField(
                  onChanged: (value) =>
                      setState(() => _query = value.trim().toLowerCase()),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search_rounded),
                    hintText: es
                        ? 'Buscar país o código'
                        : 'Search by name or code',
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      label: Text(
                        es
                            ? 'Con cosechas (${active.length})'
                            : 'With harvests (${active.length})',
                      ),
                      selected: _onlyActive,
                      onSelected: (_) => setState(() => _onlyActive = true),
                    ),
                    ChoiceChip(
                      label: Text(es ? 'Todos' : 'All countries'),
                      selected: !_onlyActive,
                      onSelected: (_) => setState(() => _onlyActive = false),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: countries.isEmpty
                    ? Center(child: Text(es ? 'Sin resultados' : 'No results'))
                    : ListView.builder(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        itemCount: countries.length,
                        itemBuilder: (context, i) {
                          final country = countries[i];
                          final selected =
                              country.code == widget.initialCountry.code;
                          return ListTile(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            selected: selected,
                            selectedTileColor:
                                context.colors.surfaceContainerHighest,
                            leading: CountryFlag(country.code, width: 34),
                            title: Text(
                              country.getName(widget.lang),
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: context.colors.onSurface,
                              ),
                            ),
                            subtitle: Text(
                              country.mainRegion ?? country.code,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: selected
                                ? Icon(
                                    Icons.check_circle_rounded,
                                    color: context.colors.primary,
                                  )
                                : null,
                            onTap: () => Navigator.pop(context, country),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
