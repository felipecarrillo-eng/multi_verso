import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../entities/character_entity.dart';
import '../data/character_api.dart';

class CharacterController with ChangeNotifier {
  final CharacterApi _api = CharacterApi();

  List<CharacterEntity> _characters = [];
  List<CharacterEntity> _favorites = [];
  String _filter = "All";

  List<CharacterEntity> get characters => _characters;
  List<CharacterEntity> get favorites => _favorites;

  List<CharacterEntity> get filteredCharacters {
    if (_filter == "All") return _characters;

    return _characters
        .where((c) => c.status.toLowerCase() == _filter.toLowerCase())
        .toList();
  }

  Future<void> loadCharacters() async {
    _characters = await _api.fetchCharacters();
    notifyListeners();
  }

  void toggleFavorite(CharacterEntity character) {
    final exists = _favorites.any((c) => c.id == character.id);

    if (exists) {
      _favorites.removeWhere((c) => c.id == character.id);
    } else {
      _favorites.add(character);
    }

    saveFavorites();
    notifyListeners();
  }

  bool isFavorite(CharacterEntity character) {
    return _favorites.any((c) => c.id == character.id);
  }

  Future<void> saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> favList =
        _favorites.map((c) => json.encode(c.toJson())).toList();

    await prefs.setStringList('favorites', favList);
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final favList = prefs.getStringList('favorites');

    if (favList != null) {
      _favorites = favList
          .map((item) => CharacterEntity.fromJson(json.decode(item)))
          .toList();
    }

    notifyListeners();
  }

  void setFilter(String filter) {
    _filter = filter;
    notifyListeners();
  }
}