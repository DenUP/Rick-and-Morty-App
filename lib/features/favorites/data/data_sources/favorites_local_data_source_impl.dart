import 'package:hive/hive.dart';

import '../../../characters/data/models/character_hive_model.dart';
import '../../domain/data_sources/favorites_local_data_source.dart';

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  final Box<CharacterHiveModel> box;

  FavoritesLocalDataSourceImpl(this.box);

  @override
  List<CharacterHiveModel> getFavorites() {
    return box.values.toList();
  }

  @override
  Future<void> addFavorite(CharacterHiveModel character) async {
    await box.put(character.id, character);
  }

  @override
  Future<void> removeFavorite(int id) async {
    await box.delete(id);
  }

  @override
  bool isFavorite(int id) {
    return box.containsKey(id);
  }
}
