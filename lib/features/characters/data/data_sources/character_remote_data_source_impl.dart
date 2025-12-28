import 'package:dio/dio.dart';
import 'package:rick_and_morty_app/features/characters/data/models/character_dto.dart';
import 'package:rick_and_morty_app/features/characters/domain/data_sources/character_remote_data_source.dart';

class CharacterRemoteDataSourceImpl implements CharacterRemoteDataSource {
  final Dio dio;

  CharacterRemoteDataSourceImpl(this.dio);

  @override
  Future<List<CharacterDto>> getCharacters(int page) async {
    final response = await dio.get(
      '/character',
      queryParameters: {'page': page},
    );

    final results = response.data['results'] as List;
    return results.map((e) => CharacterDto.fromJson(e)).toList();
  }
}
