import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';

part 'characters_event.dart';
part 'characters_state.dart';

class CharactersBloc extends Bloc<CharactersEvent, CharactersState> {
  final CharacterRepository repository;

  int _page = 1;
  bool _isFetching = false;

  CharactersBloc(this.repository) : super(CharactersInitial()) {
    on<LoadCharacters>(_onLoadCharacters);
    on<LoadNextPage>(_onLoadNextPage);
  }

  Future<void> _onLoadCharacters(
    LoadCharacters event,
    Emitter<CharactersState> emit,
  ) async {
    emit(CharactersLoading());
    try {
      _page = 1;
      final characters = await repository.getCharacters(_page);
      emit(CharactersLoaded(characters: characters, hasReachedMax: false));
    } catch (e) {
      emit(const CharactersError('Ошибка загрузки'));
    }
  }

  Future<void> _onLoadNextPage(
    LoadNextPage event,
    Emitter<CharactersState> emit,
  ) async {
    if (state is! CharactersLoaded || _isFetching) return;

    final currentState = state as CharactersLoaded;
    _isFetching = true;

    try {
      _page++;
      final newCharacters = await repository.getCharacters(_page);

      emit(
        newCharacters.isEmpty
            ? currentState.copyWith(hasReachedMax: true)
            : CharactersLoaded(
                characters: [...currentState.characters, ...newCharacters],
                hasReachedMax: false,
              ),
      );
    } catch (_) {
      emit(currentState);
    } finally {
      _isFetching = false;
    }
  }
}
