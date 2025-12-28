import 'package:rick_and_morty_app/features/characters/data/models/character_dto.dart';

abstract class CharacterRemoteDataSource {
  Future<List<CharacterDto>> getCharacters(int page);
}
