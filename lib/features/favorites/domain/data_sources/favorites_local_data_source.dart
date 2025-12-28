import '../../../characters/data/models/character_hive_model.dart';

abstract class FavoritesLocalDataSource {
  List<CharacterHiveModel> getFavorites();
  Future<void> addFavorite(CharacterHiveModel character);
  Future<void> removeFavorite(int id);
  bool isFavorite(int id);
}
