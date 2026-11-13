import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/models/species_model.dart';
import '../../../domain/repositories/catalog_repository.dart';

// ── Eventos ──
abstract class SpeciesEvent extends Equatable {
  const SpeciesEvent();
  @override
  List<Object?> get props => [];
}

class LoadSpeciesEvent extends SpeciesEvent {
  final String lang;
  const LoadSpeciesEvent({this.lang = 'es'});
  @override
  List<Object?> get props => [lang];
}

class SelectSpeciesEvent extends SpeciesEvent {
  final SpeciesModel species;
  const SelectSpeciesEvent(this.species);
  @override
  List<Object?> get props => [species];
}

// ── Estados ──
abstract class SpeciesState extends Equatable {
  const SpeciesState();
  @override
  List<Object?> get props => [];
}

class SpeciesInitial extends SpeciesState {}

class SpeciesLoading extends SpeciesState {}

class SpeciesLoaded extends SpeciesState {
  final List<SpeciesModel> species;
  final SpeciesModel? selectedSpecies;

  const SpeciesLoaded(this.species, {this.selectedSpecies});

  SpeciesLoaded copyWith({
    List<SpeciesModel>? species,
    SpeciesModel? selectedSpecies,
  }) {
    return SpeciesLoaded(
      species ?? this.species,
      selectedSpecies: selectedSpecies ?? this.selectedSpecies,
    );
  }

  @override
  List<Object?> get props => [species, selectedSpecies];
}

class SpeciesError extends SpeciesState {
  final String message;
  const SpeciesError(this.message);
  @override
  List<Object?> get props => [message];
}

// ── BLoC ──
class SpeciesBloc extends Bloc<SpeciesEvent, SpeciesState> {
  final CatalogRepository repository;

  SpeciesBloc(this.repository) : super(SpeciesInitial()) {
    on<LoadSpeciesEvent>((event, emit) async {
      emit(SpeciesLoading());
      try {
        final list = await repository.getSpecies(lang: event.lang);
        emit(SpeciesLoaded(list, selectedSpecies: list.isNotEmpty ? list.first : null));
      } catch (e) {
        emit(SpeciesError('Error al cargar especies: $e'));
      }
    });

    on<SelectSpeciesEvent>((event, emit) {
      if (state is SpeciesLoaded) {
        final current = state as SpeciesLoaded;
        emit(current.copyWith(selectedSpecies: event.species));
      }
    });
  }
}

