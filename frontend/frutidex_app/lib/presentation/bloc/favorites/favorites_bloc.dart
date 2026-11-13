import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/models/variety_model.dart';
import '../../../domain/repositories/catalog_repository.dart';

// ── Eventos ──
abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();
  @override
  List<Object?> get props => [];
}

class LoadFavoritesEvent extends FavoritesEvent {
  final String lang;
  const LoadFavoritesEvent({this.lang = 'es'});
  @override
  List<Object?> get props => [lang];
}

class ToggleFavoriteStatusEvent extends FavoritesEvent {
  final int varietyId;
  final String lang;
  const ToggleFavoriteStatusEvent(this.varietyId, {this.lang = 'es'});
  @override
  List<Object?> get props => [varietyId, lang];
}

// ── Estados ──
abstract class FavoritesState extends Equatable {
  const FavoritesState();
  @override
  List<Object?> get props => [];
}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoading extends FavoritesState {}

class FavoritesLoaded extends FavoritesState {
  final List<VarietyModel> favorites;

  const FavoritesLoaded(this.favorites);

  @override
  List<Object?> get props => [favorites];
}

class FavoritesError extends FavoritesState {
  final String message;
  const FavoritesError(this.message);
  @override
  List<Object?> get props => [message];
}

// ── BLoC ──
class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final CatalogRepository repository;

  FavoritesBloc(this.repository) : super(FavoritesInitial()) {
    on<LoadFavoritesEvent>((event, emit) async {
      emit(FavoritesLoading());
      try {
        final list = await repository.getFavorites(lang: event.lang);
        emit(FavoritesLoaded(list));
      } catch (e) {
        emit(FavoritesError('Error al cargar favoritos: $e'));
      }
    });

    on<ToggleFavoriteStatusEvent>((event, emit) async {
      try {
        await repository.toggleFavorite(event.varietyId);
        final list = await repository.getFavorites(lang: event.lang);
        emit(FavoritesLoaded(list));
      } catch (e) {
        emit(FavoritesError('Error al actualizar favorito: $e'));
      }
    });
  }
}

