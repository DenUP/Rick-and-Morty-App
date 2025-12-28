import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_app/core/theme/app_theme_mode.dart';
import 'package:rick_and_morty_app/core/theme/theme_local_data_source.dart';

class ThemeCubit extends Cubit<AppThemeMode> {
  final ThemeLocalDataSource localDataSource;

  ThemeCubit(this.localDataSource)
      : super(localDataSource.getTheme());

  void toggleTheme() {
    final newTheme = state == AppThemeMode.light
        ? AppThemeMode.dark
        : AppThemeMode.light;

    localDataSource.saveTheme(newTheme);
    emit(newTheme);
  }
}
