import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/models/variety_model.dart';
import '../../../domain/repositories/catalog_repository.dart';

// ── Eventos ──
abstract class VarietyEvent extends Equatable {
  const VarietyEvent();
  @override
  List<Object?> get props => [];
}

class LoadVarietiesBySpeciesEvent extends VarietyEvent {
  final int speciesId;
  final String lang;
  const LoadVarietiesBySpeciesEvent(this.speciesId, {this.lang = 'es'});
  @override
  List<Object?> get props => [speciesId, lang];
}

class SearchVarietiesEvent extends VarietyEvent {
  final String query;
  final String lang;
  const SearchVarietiesEvent(this.query, {this.lang = 'es'});
  @override
  List<Object?> get props => [query, lang];
}

class ToggleVarietyFavoriteEvent extends VarietyEvent {
  final int varietyId;
  const ToggleVarietyFavoriteEvent(this.varietyId);
  @override
  List<Object?> get props => [varietyId];
}

// ── Estados ──
abstract class VarietyState extends Equatable {
  const VarietyState();
  @override
  List<Object?> get props => [];
}

class VarietyInitial extends VarietyState {}

class VarietyLoading extends VarietyState {}

class VarietyLoaded extends VarietyState {
  final List<VarietyModel> varieties;
  final bool isSearch;
  final String? searchQuery;
  final int? speciesId;

  const VarietyLoaded(
    this.varieties, {
    this.isSearch = false,
    this.searchQuery,
    this.speciesId,
  });

  @override
  List<Object?> get props => [varieties, isSearch, searchQuery, speciesId];
}

class VarietyError extends VarietyState {
  final String message;
  const VarietyError(this.message);
  @override
  List<Object?> get props => [message];
}

// ── BLoC ──
class VarietyBloc extends Bloc<VarietyEvent, VarietyState> {
  final CatalogRepository repository;

  VarietyBloc(this.repository) : super(VarietyInitial()) {
    on<LoadVarietiesBySpeciesEvent>((event, emit) async {
      emit(VarietyLoading());
      try {
        final list = await repository.getVarietiesBySpecies(event.speciesId, lang: event.lang);
        emit(VarietyLoaded(list, speciesId: event.speciesId));
      } catch (e) {
        emit(VarietyError('Error al cargar variedades: $e'));
      }
    });

    on<SearchVarietiesEvent>((event, emit) async {
      if (event.query.trim().isEmpty) {
        emit(const VarietyLoaded([]));
        return;
      }
      emit(VarietyLoading());
      try {
        final list = await repository.searchVarieties(event.query, lang: event.lang);
        emit(VarietyLoaded(list, isSearch: true, searchQuery: event.query));
      } catch (e) {
        emit(VarietyError('Error al buscar variedades: $e'));
      }
    });

    on<ToggleVarietyFavoriteEvent>((event, emit) async {
      if (state is VarietyLoaded) {
        final current = state as VarietyLoaded;
        final isFav = await repository.toggleFavorite(event.varietyId);
        final updated = current.varieties.map((v) {
          if (v.id == event.varietyId) {
            return v.copyWith(isFavorite: isFav);
          }
          return v;
        }).toList();
        emit(VarietyLoaded(
          updated,
          isSearch: current.isSearch,
          searchQuery: current.searchQuery,
        ));
      }
    });
  }
}

