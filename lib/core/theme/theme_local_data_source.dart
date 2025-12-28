import 'package:hive/hive.dart';
import 'app_theme_mode.dart';

abstract class ThemeLocalDataSource {
  AppThemeMode getTheme();
  Future<void> saveTheme(AppThemeMode mode);
}

class ThemeLocalDataSourceImpl implements ThemeLocalDataSource {
  final Box box;

  ThemeLocalDataSourceImpl(this.box);

  @override
  AppThemeMode getTheme() {
    final value = box.get('theme', defaultValue: 'light');
    return value == 'dark'
        ? AppThemeMode.dark
        : AppThemeMode.light;
  }

  @override
  Future<void> saveTheme(AppThemeMode mode) async {
    await box.put(
      'theme',
      mode == AppThemeMode.dark ? 'dark' : 'light',
    );
  }
}
