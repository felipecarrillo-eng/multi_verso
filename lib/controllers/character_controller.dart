import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Character {
  final int id;
  final String name;
  final String status;
  final String image;

  Character({
    required this.id,
    required this.name,
    required this.status,
    required this.image,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      image: json['image'],
    );
  }
}

class CharacterController extends ChangeNotifier {
  List<Character> characters = [];
  List<Character> favorites = [];
  bool isLoading = false;

  CharacterController() {
    fetchCharacters();
  }

  Future<void> fetchCharacters() async {
    isLoading = true;
    notifyListeners();
    try {
      final response = await http.get(Uri.parse('https://rickandmortyapi.com/api/character'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        characters = (data['results'] as List).map((json) => Character.fromJson(json)).toList();
      }
    } catch (e) {
      // Handle error
    }
    isLoading = false;
    notifyListeners();
  }

  bool isFavorite(Character character) {
    return favorites.contains(character);
  }

  void toggleFavorite(Character character) {
    if (favorites.contains(character)) {
      favorites.remove(character);
    } else {
      favorites.add(character);
    }
    notifyListeners();
  }
}