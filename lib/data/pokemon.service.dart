import 'dart:convert';
import 'models/pokemon.model.dart';

import 'package:http/http.dart' as http;

class PokemonService {
  static Future<List<Pokemon>> getAll() async {
    const String baseUrl = 'pokebuildapi.fr';
    var url = Uri.https(baseUrl, '/api/v1/pokemon');

    try {
      var response = await http.get(url);

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        var dataMapped = data.map((e) => Pokemon.fromJson(e)).toList();
        return dataMapped;
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }
}
