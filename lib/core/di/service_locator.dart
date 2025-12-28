import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:rick_and_morty_app/core/theme/cubit/theme_cubit.dart';
import 'package:rick_and_morty_app/core/theme/theme_local_data_source.dart';
import 'package:rick_and_morty_app/features/characters/data/models/character_hive_model.dart';
import 'package:rick_and_morty_app/features/favorites/data/repositories/favorites_repository_impl.dart';
import 'package:rick_and_morty_app/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:rick_and_morty_app/features/favorites/presentation/bloc/favorites_bloc.dart';

import '../../features/characters/data/data_sources/character_remote_data_source_impl.dart';
import '../../features/characters/domain/data_sources/character_remote_data_source.dart';
import '../../features/characters/presentation/bloc/characters_bloc.dart';
import '../../features/favorites/data/data_sources/favorites_local_data_source_impl.dart';
import '../../features/favorites/domain/data_sources/favorites_local_data_source.dart';
import '../network/dio_client.dart';
import '../../features/characters/data/repositories/character_repository_impl.dart';
import '../../features/characters/domain/repositories/character_repository.dart';

final sl = GetIt.instance;

Future<void> initServiceLocator() async {
  // Core
  sl.registerLazySingleton<Dio>(() => DioClient().dio);

  // Data sources
  sl.registerLazySingleton<CharacterRemoteDataSource>(
    () => CharacterRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<CharacterRepository>(
    () => CharacterRepositoryImpl(sl()),
  );

  // Blocs
  sl.registerFactory(() => CharactersBloc(sl()));

  sl.registerLazySingleton(() => Hive.box<CharacterHiveModel>('favorites'));

  sl.registerLazySingleton<FavoritesLocalDataSource>(
    () => FavoritesLocalDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepositoryImpl(sl()),
  );

  sl.registerFactory(() => FavoritesBloc(sl()));

  sl.registerLazySingleton(() => Hive.box('settings'));

  sl.registerLazySingleton<ThemeLocalDataSource>(
    () => ThemeLocalDataSourceImpl(sl()),
  );

  sl.registerLazySingleton(() => ThemeCubit(sl()));
}
