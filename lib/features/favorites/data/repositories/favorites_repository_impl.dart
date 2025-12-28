import '../../../characters/domain/entities/character.dart';
import '../../../characters/data/mappers/character_hive_mapper.dart';
import '../../domain/data_sources/favorites_local_data_source.dart';
import '../../domain/repositories/favorites_repository.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesLocalDataSource localDataSource;

  FavoritesRepositoryImpl(this.localDataSource);

  @override
  List<Character> getFavorites() {
    return localDataSource.getFavorites().map((e) => e.toEntity()).toList();
  }

  @override
  Future<void> add(Character character) async {
    await localDataSource.addFavorite(character.toHive());
  }

  @override
  Future<void> remove(int id) async {
    await localDataSource.removeFavorite(id);
  }

  @override
  bool isFavorite(int id) {
    return localDataSource.isFavorite(id);
  }
}
