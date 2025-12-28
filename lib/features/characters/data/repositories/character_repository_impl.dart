import '../../domain/data_sources/character_remote_data_source.dart';
import '../../domain/entities/character.dart';
import '../../domain/repositories/character_repository.dart';
import '../mappers/character_mapper.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final CharacterRemoteDataSource remoteDataSource;

  CharacterRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Character>> getCharacters(int page) async {
    final dtoList = await remoteDataSource.getCharacters(page);
    return dtoList.map((e) => e.toEntity()).toList();
  }
}
