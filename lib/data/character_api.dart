import 'dart:convert';
import 'package:http/http.dart' as http;
import '../entities/character_entity.dart';

class CharacterApi {
  final String url = "https://rickandmortyapi.com/api/character";

  Future<List<CharacterEntity>> fetchCharacters() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data['results'];

      return results.map((e) => CharacterEntity.fromJson(e)).toList();
    } else {
      throw Exception("Error al cargar personajes");
    }
  }
}