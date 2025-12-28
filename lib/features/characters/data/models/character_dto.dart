class CharacterDto {
  final int id;
  final String name;
  final String image;
  final String status;
  final String species;
  final String locationName;

  CharacterDto({
    required this.id,
    required this.name,
    required this.image,
    required this.status,
    required this.species,
    required this.locationName,
  });

  factory CharacterDto.fromJson(Map<String, dynamic> json) {
    return CharacterDto(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      status: json['status'],
      species: json['species'],
      locationName: json['location']['name'],
    );
  }
}
