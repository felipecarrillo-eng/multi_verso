import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/character_controller.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CharacterController>(
      builder: (context, controller, child) {
        final favorites = controller.favorites;

        return Scaffold(
          appBar: AppBar(title: const Text('Favoritos'), centerTitle: true),
          body: favorites.isEmpty
              ? const Center(child: Text('Aún no hay favoritos.'))
              : ListView.builder(
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {
                    final character = favorites[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        leading: Image.network(
                          character.image,
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.broken_image),
                        ),
                        title: Text(character.name),
                        subtitle: Text('Estado: ${character.status}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.favorite, color: Colors.red),
                          onPressed: () {
                            controller.toggleFavorite(character);
                          },
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
