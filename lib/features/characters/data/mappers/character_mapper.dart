import '../../domain/entities/character.dart';
import '../models/character_dto.dart';

extension CharacterMapper on CharacterDto {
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
