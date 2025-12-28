import '../../domain/entities/character.dart';
import '../models/character_hive_model.dart';

extension CharacterToHive on Character {
  CharacterHiveModel toHive() {
    return CharacterHiveModel(
      id: id,
      name: name,
      image: image,
      status: status,
      species: species,
      locationName: locationName,
    );
  }
}

extension HiveToCharacter on CharacterHiveModel {
  Character toEntity() {
    return Character(
      id: id,
      name: name,
      image: image,
      status: status,
      species: species,
      locationName: locationName,
    );
  }
}
