import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/character_controller.dart';

class ExploreView extends StatefulWidget {
  const ExploreView({super.key});

  @override
  State<ExploreView> createState() => _ExploreViewState();
}

class _ExploreViewState extends State<ExploreView> {
  bool _isLoading = true;
  final List<String> _statusOptions = ['All', 'Alive', 'Dead', 'unknown'];

  @override
  void initState() {
    super.initState();
    _initData();
  }

  Future<void> _initData() async {
    final controller = context.read<CharacterController>();
    await controller.loadFavorites();
    await controller.loadCharacters();
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CharacterController>(
      builder: (context, controller, child) {
        if (_isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final characters = controller.filteredCharacters;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Explorar personajes'),
            centerTitle: true,
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    const Text('Estado:'),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButton<String>(
                        value:
                            controller.filteredCharacters ==
                                controller.characters
                            ? 'All'
                            : _statusOptions.firstWhere(
                                (e) =>
                                    e.toLowerCase() ==
                                    controller.filteredCharacters.first.status
                                        .toLowerCase(),
                                orElse: () => 'All',
                              ),
                        isExpanded: true,
                        items: _statusOptions
                            .map(
                              (status) => DropdownMenuItem(
                                value: status,
                                child: Text(status),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            controller.setFilter(value);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: characters.isEmpty
                    ? const Center(
                        child: Text('No hay personajes para mostrar.'),
                      )
                    : ListView.builder(
                        itemCount: characters.length,
                        itemBuilder: (context, index) {
                          final character = characters[index];
                          final isFavorite = controller.isFavorite(character);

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
                                icon: Icon(
                                  isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: isFavorite ? Colors.red : null,
                                ),
                                onPressed: () {
                                  controller.toggleFavorite(character);
                                },
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
