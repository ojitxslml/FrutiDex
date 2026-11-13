import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/models/variety_model.dart';
import '../../../domain/repositories/catalog_repository.dart';

// ── Eventos ──
abstract class HarvestCalendarEvent extends Equatable {
  const HarvestCalendarEvent();
  @override
  List<Object?> get props => [];
}

class LoadHarvestCalendarEvent extends HarvestCalendarEvent {
  final int? week;
  final int? hemisphere; // 1 = South, 2 = North
  final String? country;
  final String lang;

  const LoadHarvestCalendarEvent({
    this.week,
    this.hemisphere,
    this.country,
    this.lang = 'es',
  });

  @override
  List<Object?> get props => [week, hemisphere, country, lang];
}

class ChangeHarvestWeekEvent extends HarvestCalendarEvent {
  final int week;
  final String lang;
  const ChangeHarvestWeekEvent(this.week, {this.lang = 'es'});
  @override
  List<Object?> get props => [week, lang];
}

class ChangeHarvestHemisphereEvent extends HarvestCalendarEvent {
  final int hemisphere;
  final String lang;
  const ChangeHarvestHemisphereEvent(this.hemisphere, {this.lang = 'es'});
  @override
  List<Object?> get props => [hemisphere, lang];
}

class ChangeCountryEvent extends HarvestCalendarEvent {
  final String country;
  final int defaultHemisphere;
  final String lang;

  const ChangeCountryEvent(
    this.country, {
    this.defaultHemisphere = 1,
    this.lang = 'es',
  });

  @override
  List<Object?> get props => [country, defaultHemisphere, lang];
}

// ── Estados ──
abstract class HarvestCalendarState extends Equatable {
  const HarvestCalendarState();
  @override
  List<Object?> get props => [];
}

class HarvestCalendarInitial extends HarvestCalendarState {}

class HarvestCalendarLoading extends HarvestCalendarState {}

class HarvestCalendarLoaded extends HarvestCalendarState {
  final int currentWeek;
  final int hemisphere; // 1 = South, 2 = North
  final String country;
  final List<VarietyModel> varieties;

  const HarvestCalendarLoaded({
    required this.currentWeek,
    required this.hemisphere,
    required this.country,
    required this.varieties,
  });

  HarvestCalendarLoaded copyWith({
    int? currentWeek,
    int? hemisphere,
    String? country,
    List<VarietyModel>? varieties,
  }) {
    return HarvestCalendarLoaded(
      currentWeek: currentWeek ?? this.currentWeek,
      hemisphere: hemisphere ?? this.hemisphere,
      country: country ?? this.country,
      varieties: varieties ?? this.varieties,
    );
  }

  @override
  List<Object?> get props => [currentWeek, hemisphere, country, varieties];
}

class HarvestCalendarError extends HarvestCalendarState {
  final String message;
  const HarvestCalendarError(this.message);
  @override
  List<Object?> get props => [message];
}

// ── BLoC ──
class HarvestCalendarBloc
    extends Bloc<HarvestCalendarEvent, HarvestCalendarState> {
  final CatalogRepository repository;

  HarvestCalendarBloc(this.repository) : super(HarvestCalendarInitial()) {
    on<LoadHarvestCalendarEvent>((event, emit) async {
      emit(HarvestCalendarLoading());
      try {
        final week = event.week ?? _getCurrentIsoWeek();
        final hemi = event.hemisphere ?? 1;
        final country = event.country ?? 'Chile';
        final list = await repository.getVarietiesByHarvestCalendar(
          week,
          hemi,
          lang: event.lang,
          country: country,
        );
        emit(HarvestCalendarLoaded(
          currentWeek: week,
          hemisphere: hemi,
          country: country,
          varieties: list,
        ));
      } catch (e) {
        emit(HarvestCalendarError('Error al cargar calendario de cosecha: $e'));
      }
    });

    on<ChangeHarvestWeekEvent>((event, emit) async {
      final currentHemi = state is HarvestCalendarLoaded
          ? (state as HarvestCalendarLoaded).hemisphere
          : 1;
      final currentCountry = state is HarvestCalendarLoaded
          ? (state as HarvestCalendarLoaded).country
          : 'Chile';

      emit(HarvestCalendarLoading());
      try {
        final list = await repository.getVarietiesByHarvestCalendar(
          event.week,
          currentHemi,
          lang: event.lang,
          country: currentCountry,
        );
        emit(HarvestCalendarLoaded(
          currentWeek: event.week,
          hemisphere: currentHemi,
          country: currentCountry,
          varieties: list,
        ));
      } catch (e) {
        emit(HarvestCalendarError('Error al filtrar por semana: $e'));
      }
    });

    on<ChangeHarvestHemisphereEvent>((event, emit) async {
      final currentWeek = state is HarvestCalendarLoaded
          ? (state as HarvestCalendarLoaded).currentWeek
          : _getCurrentIsoWeek();
      final currentCountry = state is HarvestCalendarLoaded
          ? (state as HarvestCalendarLoaded).country
          : 'Chile';

      emit(HarvestCalendarLoading());
      try {
        final list = await repository.getVarietiesByHarvestCalendar(
          currentWeek,
          event.hemisphere,
          lang: event.lang,
          country: currentCountry,
        );
        emit(HarvestCalendarLoaded(
          currentWeek: currentWeek,
          hemisphere: event.hemisphere,
          country: currentCountry,
          varieties: list,
        ));
      } catch (e) {
        emit(HarvestCalendarError('Error al cambiar hemisferio: $e'));
      }
    });

    on<ChangeCountryEvent>((event, emit) async {
      final currentWeek = state is HarvestCalendarLoaded
          ? (state as HarvestCalendarLoaded).currentWeek
          : _getCurrentIsoWeek();

      emit(HarvestCalendarLoading());
      try {
        final list = await repository.getVarietiesByHarvestCalendar(
          currentWeek,
          event.defaultHemisphere,
          lang: event.lang,
          country: event.country,
        );
        emit(HarvestCalendarLoaded(
          currentWeek: currentWeek,
          hemisphere: event.defaultHemisphere,
          country: event.country,
          varieties: list,
        ));
      } catch (e) {
        emit(HarvestCalendarError('Error al cambiar de país: $e'));
      }
    });
  }

  static int _getCurrentIsoWeek() {
    final now = DateTime.now();
    final firstDayOfYear = DateTime(now.year, 1, 1);
    final daysOffset = firstDayOfYear.weekday - 1;
    final firstMonday = firstDayOfYear.subtract(Duration(days: daysOffset));
    final diff = now.difference(firstMonday).inDays;
    final week = (diff / 7).floor() + 1;
    return week.clamp(1, 52);
  }
}
