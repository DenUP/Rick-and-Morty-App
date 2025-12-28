import '../../../characters/domain/entities/character.dart';

abstract class FavoritesRepository {
  List<Character> getFavorites();
  Future<void> add(Character character);
  Future<void> remove(int id);
  bool isFavorite(int id);
}
