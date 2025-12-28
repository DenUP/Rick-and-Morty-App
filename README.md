# Rick and Morty Characters App

Flutter-приложение для просмотра персонажей мультсериала «Рик и Морти»
с поддержкой пагинации, оффлайн-доступа и избранного.

## 📱 Функциональность
- Загрузка персонажей из публичного REST API
- Пагинация при скролле
- Добавление / удаление персонажей в избранное
- Оффлайн-доступ к избранным персонажам
- Светлая и тёмная тема с сохранением выбора
- BottomNavigationBar для навигации

## 🧱 Архитектура
Проект построен с использованием:
- Clean Architecture (data / domain / presentation)
- MVVM-подхода
- Bloc (flutter_bloc) для управления состоянием
- Dependency Injection через GetIt

## 🛠 Используемые технологии
- Flutter
- Dart
- REST API (rickandmortyapi.com)
- flutter_bloc
- Hive / hive_flutter
- Dio
- GetIt

## 🚀 Запуск проекта

```bash
1. flutter pub get
2. dart run build_runner build --delete-conflicting-outputs
3. flutter run
