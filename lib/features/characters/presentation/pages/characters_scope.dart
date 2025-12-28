import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/service_locator.dart';
import '../../../favorites/presentation/bloc/favorites_bloc.dart';
import '../bloc/characters_bloc.dart';
import 'characters_page.dart';

class CharactersScope extends StatelessWidget {
  const CharactersScope({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<CharactersBloc>()..add(LoadCharacters()),
        ),
        BlocProvider(create: (_) => sl<FavoritesBloc>()..add(LoadFavorites())),
      ],
      child: const CharactersPage(),
    );
  }
}
