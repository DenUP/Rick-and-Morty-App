import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:rick_and_morty_app/core/theme/app_theme_mode.dart';
import 'package:rick_and_morty_app/core/theme/cubit/theme_cubit.dart';
import 'package:rick_and_morty_app/core/widgets/main_navigation.dart';
import 'package:rick_and_morty_app/features/characters/data/models/character_hive_model.dart';
import 'core/di/service_locator.dart';
import 'core/theme/app_themes.dart';

void main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(CharacterHiveModelAdapter());
  await Hive.openBox('settings');
  await Hive.openBox<CharacterHiveModel>('favorites');
  WidgetsFlutterBinding.ensureInitialized();
  await initServiceLocator();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, AppThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: themeMode == AppThemeMode.dark
                ? ThemeMode.dark
                : ThemeMode.light,
            home: const MainNavigation(),
          );
        },
      ),
    );
  }
}
