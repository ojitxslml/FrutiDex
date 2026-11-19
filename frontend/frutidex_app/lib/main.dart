import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'data/database/app_database.dart';
import 'data/database/data_seeder.dart';
import 'data/repositories/catalog_repository_impl.dart';
import 'domain/repositories/catalog_repository.dart';
import 'presentation/bloc/country/country_cubit.dart';
import 'presentation/bloc/favorites/favorites_bloc.dart';
import 'presentation/bloc/harvest_calendar/harvest_calendar_bloc.dart';
import 'presentation/bloc/language/language_cubit.dart';
import 'presentation/bloc/species/species_bloc.dart';
import 'presentation/bloc/variety/variety_bloc.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/bloc/theme/theme_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database = AppDatabase();

  final seeder = DataSeeder(database);
  await seeder.seedIfEmpty();

  final catalogRepository = CatalogRepositoryImpl(database);

  final preferences = await SharedPreferences.getInstance();
  runApp(
    BlocProvider(
      create: (_) => ThemeCubit(preferences),
      child: FrutiDexApp(catalogRepository: catalogRepository),
    ),
  );
}

// Gemini (Google) assisted with Flutter app development.
class FrutiDexApp extends StatefulWidget {
  final CatalogRepository catalogRepository;

  const FrutiDexApp({super.key, required this.catalogRepository});

  @override
  State<FrutiDexApp> createState() => _FrutiDexAppState();
}

class _FrutiDexAppState extends State<FrutiDexApp> with WidgetsBindingObserver {
  late final Timer _photoRefresh;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_refreshPhotos());
    _photoRefresh = Timer.periodic(const Duration(minutes: 1), (_) {
      if (WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed) {
        unawaited(_refreshPhotos());
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(_refreshPhotos());
  }

  // Codex (OpenAI) helped refresh photos when the app returns to the foreground.
  Future<void> _refreshPhotos() async {
    try {
      await widget.catalogRepository.syncWithBackend();
    } catch (error) {
      debugPrint('Error al actualizar las fotos del catálogo: $error');
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _photoRefresh.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final catalogRepository = widget.catalogRepository;
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CatalogRepository>.value(value: catalogRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<LanguageCubit>(create: (_) => LanguageCubit()),
          BlocProvider<CountryCubit>(create: (_) => CountryCubit()),
          BlocProvider<SpeciesBloc>(
            create: (_) => SpeciesBloc(catalogRepository)
              ..add(const LoadSpeciesEvent(lang: AppConstants.defaultLanguage)),
          ),
          BlocProvider<VarietyBloc>(
            create: (_) => VarietyBloc(catalogRepository),
          ),
          BlocProvider<HarvestCalendarBloc>(
            create: (_) => HarvestCalendarBloc(catalogRepository)
              ..add(
                const LoadHarvestCalendarEvent(
                  lang: AppConstants.defaultLanguage,
                ),
              ),
          ),
          BlocProvider<FavoritesBloc>(
            create: (_) => FavoritesBloc(catalogRepository)
              ..add(
                const LoadFavoritesEvent(lang: AppConstants.defaultLanguage),
              ),
          ),
        ],
        child: MaterialApp(
          title: AppConstants.appName,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: context.watch<ThemeCubit>().state,
          debugShowCheckedModeBanner: false,
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
