import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/service_locator.dart';
import '../bloc/favorites_bloc.dart';
import '../../../characters/presentation/widgets/character_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<FavoritesBloc>()..add(LoadFavorites()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Favorites')),
        body: BlocBuilder<FavoritesBloc, FavoritesState>(
          builder: (context, state) {
            if (state is FavoritesLoaded) {
              if (state.favorites.isEmpty) {
                return const Center(child: Text('Нет избранных персонажей'));
              }

              return ListView.builder(
                itemCount: state.favorites.length,
                itemBuilder: (_, index) {
                  final character = state.favorites[index];
                  return CharacterCard(
                    character: character,
                    isFavorite: true,
                    onFavoriteTap: () {
                      context.read<FavoritesBloc>().add(
                        ToggleFavorite(character),
                      );
                    },
                  );
                },
              );
            }

            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
