import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/cubit/theme_cubit.dart';
import '../../../favorites/presentation/bloc/favorites_bloc.dart';
import '../bloc/characters_bloc.dart';
import '../widgets/character_card.dart';

class CharactersPage extends StatefulWidget {
  const CharactersPage({super.key});

  @override
  State<CharactersPage> createState() => _CharactersPageState();
}

class _CharactersPageState extends State<CharactersPage> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<CharactersBloc>().add(LoadNextPage());
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Characters'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () {
              context.read<ThemeCubit>().toggleTheme();
            },
          ),
        ],
      ),
      body: BlocBuilder<CharactersBloc, CharactersState>(
        builder: (context, charState) {
          if (charState is CharactersLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (charState is CharactersLoaded) {
            return BlocBuilder<FavoritesBloc, FavoritesState>(
              builder: (context, favState) {
                final favorites = favState is FavoritesLoaded
                    ? favState.favorites
                    : [];

                return ListView.builder(
                  controller: _scrollController,
                  itemCount: charState.hasReachedMax
                      ? charState.characters.length
                      : charState.characters.length + 1,
                  itemBuilder: (_, index) {
                    if (index >= charState.characters.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    final character = charState.characters[index];
                    final isFavorite = favorites.any(
                      (c) => c.id == character.id,
                    );

                    return CharacterCard(
                      character: character,
                      isFavorite: isFavorite,
                      onFavoriteTap: () {
                        context.read<FavoritesBloc>().add(
                          ToggleFavorite(character),
                        );
                      },
                    );
                  },
                );
              },
            );
          }

          if (charState is CharactersError) {
            return Center(child: Text(charState.message));
          }

          return const SizedBox();
        },
      ),
    );
  }
}
