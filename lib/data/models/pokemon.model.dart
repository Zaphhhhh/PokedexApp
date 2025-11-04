import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:pokedex_app/data/models/pokemon_evol.model.dart';
import 'package:pokedex_app/data/models/pokemon_stats.model.dart';
import 'package:pokedex_app/data/models/pokemon_type.model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pokemon.model.g.dart';

@JsonSerializable()
class Pokemon {
  const Pokemon({
    required this.id,
    required this.pokedexId,
    required this.name,
    required this.image,
    required this.stats,
    required this.apiTypes,
    required this.apiGeneration,
    required this.apiEvolutions,
    required this.apiPreEvolution,
  });

  final int id;
  final int pokedexId;
  final String name;
  final String image;
  final PokemonStats stats;
  final List<PokemonType> apiTypes;
  final int apiGeneration;
  final List<PokemonEvol> apiEvolutions;
  final PokemonEvol? apiPreEvolution;

  factory Pokemon.fromJson(Map<String, dynamic> json) =>
      _$PokemonFromJson(json);

  /// Crée une instance de Pokemon à partir du JSON retourné par la PokéAPI.
  /// Note : C'est une version simplifiée. La récupération de la génération et des évolutions
  /// nécessite des appels API supplémentaires et plus complexes.
  factory Pokemon.fromApiJson(Map<String, dynamic> json) {
    final types = (json['types'] as List)
        .map(
          (typeInfo) => PokemonType(
            name: typeInfo['type']['name'],
            image: '', // L'API ne fournit pas d'image pour le type ici
          ),
        )
        .toList();

    return Pokemon(
      id: json['id'],
      pokedexId: json['id'],
      name: json['name'],
      image: json['sprites']['other']['official-artwork']['front_default'],
      stats: PokemonStats.mock(),
      // À remplacer par un vrai parsing des stats
      apiTypes: types,
      // La génération et les évolutions nécessitent des appels plus complexes
      // à l'endpoint 'pokemon-species'. Nous mettons des valeurs par défaut ici.
      apiGeneration: 1,
      apiEvolutions: [],
      apiPreEvolution: null,
    );
  }

  /// Récupère une liste de Pokémon depuis la PokéAPI.
  static Future<List<Pokemon>> getAll() async {
    // On demande un grand nombre de Pokémon pour tous les avoir (il y en a ~1025 actuellement)
    final response = await http.get(
      Uri.parse('https://pokeapi.co/api/v2/pokemon?limit=151'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> results = data['results'];

      // Crée une liste de Futures pour toutes les requêtes de détails
      final List<Future<Pokemon>> pokemonFutures = results.map((item) async {
        final detailResponse = await http.get(Uri.parse(item['url']));
        if (detailResponse.statusCode == 200) {
          final pokemonDetail = json.decode(detailResponse.body);
          return Pokemon.fromApiJson(pokemonDetail);
        } else {
          throw Exception('Failed to load pokemon details for ${item['name']}');
        }
      }).toList();

      // Attend que toutes les requêtes de détails soient terminées
      final List<Pokemon> pokemons = await Future.wait(pokemonFutures);
      return pokemons;
    } else {
      throw Exception('Failed to load pokemon list');
    }
  }

  // Plusieurs Pokémon de test
  static List<Pokemon> mockList() => [
    Pokemon(
      id: 1,
      pokedexId: 1,
      name: 'Bulbizarre',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/1.png',
      stats: PokemonStats.mock(),
      apiTypes: [
        PokemonType(name: 'Plante', image: ''),
        PokemonType(name: 'Poison', image: ''),
      ],
      apiGeneration: 1,
      apiEvolutions: [
        PokemonEvol(pokedexId: 2, name: 'Herbizarre'),
        PokemonEvol(pokedexId: 3, name: 'Florizarre'),
      ],
      apiPreEvolution: null,
    ),
    Pokemon(
      id: 2,
      pokedexId: 2,
      name: 'Herbizarre',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/2.png',
      stats: PokemonStats.mock(),
      apiTypes: [
        PokemonType(name: 'Plante', image: ''),
        PokemonType(name: 'Poison', image: ''),
      ],
      apiGeneration: 1,
      apiEvolutions: [PokemonEvol(pokedexId: 3, name: 'Florizarre')],
      apiPreEvolution: PokemonEvol(pokedexId: 1, name: 'Bulbizarre'),
    ),
    Pokemon(
      id: 3,
      pokedexId: 3,
      name: 'Florizarre',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/3.png',
      stats: PokemonStats.mock(),
      apiTypes: [
        PokemonType(name: 'Plante', image: ''),
        PokemonType(name: 'Poison', image: ''),
      ],
      apiGeneration: 1,
      apiEvolutions: [],
      apiPreEvolution: PokemonEvol(pokedexId: 2, name: 'Herbizarre'),
    ),
    Pokemon(
      id: 4,
      pokedexId: 4,
      name: 'Salamèche',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/4.png',
      stats: PokemonStats.mock(),
      apiTypes: [PokemonType(name: 'Feu', image: '')],
      apiGeneration: 1,
      apiEvolutions: [
        PokemonEvol(pokedexId: 5, name: 'Reptincel'),
        PokemonEvol(pokedexId: 6, name: 'Dracaufeu'),
      ],
      apiPreEvolution: null,
    ),
    Pokemon(
      id: 5,
      pokedexId: 5,
      name: 'Reptincel',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/5.png',
      stats: PokemonStats.mock(),
      apiTypes: [PokemonType(name: 'Feu', image: '')],
      apiGeneration: 1,
      apiEvolutions: [PokemonEvol(pokedexId: 6, name: 'Dracaufeu')],
      apiPreEvolution: PokemonEvol(pokedexId: 4, name: 'Salamèche'),
    ),
    Pokemon(
      id: 6,
      pokedexId: 6,
      name: 'Dracaufeu',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/6.png',
      stats: PokemonStats.mock(),
      apiTypes: [
        PokemonType(name: 'Feu', image: ''),
        PokemonType(name: 'Vol', image: ''),
      ],
      apiGeneration: 1,
      apiEvolutions: [],
      apiPreEvolution: PokemonEvol(pokedexId: 5, name: 'Reptincel'),
    ),
    Pokemon(
      id: 7,
      pokedexId: 7,
      name: 'Carapuce',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/7.png',
      stats: PokemonStats.mock(),
      apiTypes: [PokemonType(name: 'Eau', image: '')],
      apiGeneration: 1,
      apiEvolutions: [
        PokemonEvol(pokedexId: 8, name: 'Carabaffe'),
        PokemonEvol(pokedexId: 9, name: 'Tortank'),
      ],
      apiPreEvolution: null,
    ),
    Pokemon(
      id: 8,
      pokedexId: 8,
      name: 'Carabaffe',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/8.png',
      stats: PokemonStats.mock(),
      apiTypes: [PokemonType(name: 'Eau', image: '')],
      apiGeneration: 1,
      apiEvolutions: [PokemonEvol(pokedexId: 9, name: 'Tortank')],
      apiPreEvolution: PokemonEvol(pokedexId: 7, name: 'Carapuce'),
    ),
    Pokemon(
      id: 9,
      pokedexId: 9,
      name: 'Tortank',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/9.png',
      stats: PokemonStats.mock(),
      apiTypes: [PokemonType(name: 'Eau', image: '')],
      apiGeneration: 1,
      apiEvolutions: [],
      apiPreEvolution: PokemonEvol(pokedexId: 8, name: 'Carabaffe'),
    ),
    Pokemon(
      id: 10,
      pokedexId: 10,
      name: 'Chenipan',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/10.png',
      stats: PokemonStats.mock(),
      apiTypes: [PokemonType(name: 'Insecte', image: '')],
      apiGeneration: 1,
      apiEvolutions: [
        PokemonEvol(pokedexId: 11, name: 'Chrysacier'),
        PokemonEvol(pokedexId: 12, name: 'Papilusion'),
      ],
      apiPreEvolution: null,
    ),
    Pokemon(
      id: 11,
      pokedexId: 11,
      name: 'Chrysacier',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/11.png',
      stats: PokemonStats.mock(),
      apiTypes: [PokemonType(name: 'Insecte', image: '')],
      apiGeneration: 1,
      apiEvolutions: [PokemonEvol(pokedexId: 12, name: 'Papilusion')],
      apiPreEvolution: PokemonEvol(pokedexId: 10, name: 'Chenipan'),
    ),
    Pokemon(
      id: 12,
      pokedexId: 12,
      name: 'Papilusion',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/12.png',
      stats: PokemonStats.mock(),
      apiTypes: [
        PokemonType(name: 'Insecte', image: ''),
        PokemonType(name: 'Vol', image: ''),
      ],
      apiGeneration: 1,
      apiEvolutions: [],
      apiPreEvolution: PokemonEvol(pokedexId: 11, name: 'Chrysacier'),
    ),
    Pokemon(
      id: 13,
      pokedexId: 13,
      name: 'Aspicot',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/13.png',
      stats: PokemonStats.mock(),
      apiTypes: [
        PokemonType(name: 'Insecte', image: ''),
        PokemonType(name: 'Poison', image: ''),
      ],
      apiGeneration: 1,
      apiEvolutions: [
        PokemonEvol(pokedexId: 14, name: 'Coconfort'),
        PokemonEvol(pokedexId: 15, name: 'Dardargnan'),
      ],
      apiPreEvolution: null,
    ),
    Pokemon(
      id: 14,
      pokedexId: 14,
      name: 'Coconfort',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/14.png',
      stats: PokemonStats.mock(),
      apiTypes: [
        PokemonType(name: 'Insecte', image: ''),
        PokemonType(name: 'Poison', image: ''),
      ],
      apiGeneration: 1,
      apiEvolutions: [PokemonEvol(pokedexId: 15, name: 'Dardargnan')],
      apiPreEvolution: PokemonEvol(pokedexId: 13, name: 'Aspicot'),
    ),
    Pokemon(
      id: 15,
      pokedexId: 15,
      name: 'Dardargnan',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/15.png',
      stats: PokemonStats.mock(),
      apiTypes: [
        PokemonType(name: 'Insecte', image: ''),
        PokemonType(name: 'Poison', image: ''),
      ],
      apiGeneration: 1,
      apiEvolutions: [],
      apiPreEvolution: PokemonEvol(pokedexId: 14, name: 'Coconfort'),
    ),
    Pokemon(
      id: 16,
      pokedexId: 16,
      name: 'Roucool',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/16.png',
      stats: PokemonStats.mock(),
      apiTypes: [
        PokemonType(name: 'Normal', image: ''),
        PokemonType(name: 'Vol', image: ''),
      ],
      apiGeneration: 1,
      apiEvolutions: [
        PokemonEvol(pokedexId: 17, name: 'Roucoups'),
        PokemonEvol(pokedexId: 18, name: 'Roucarnage'),
      ],
      apiPreEvolution: null,
    ),
    Pokemon(
      id: 17,
      pokedexId: 17,
      name: 'Roucoups',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/17.png',
      stats: PokemonStats.mock(),
      apiTypes: [
        PokemonType(name: 'Normal', image: ''),
        PokemonType(name: 'Vol', image: ''),
      ],
      apiGeneration: 1,
      apiEvolutions: [PokemonEvol(pokedexId: 18, name: 'Roucarnage')],
      apiPreEvolution: PokemonEvol(pokedexId: 16, name: 'Roucool'),
    ),
    Pokemon(
      id: 18,
      pokedexId: 18,
      name: 'Roucarnage',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/18.png',
      stats: PokemonStats.mock(),
      apiTypes: [
        PokemonType(name: 'Normal', image: ''),
        PokemonType(name: 'Vol', image: ''),
      ],
      apiGeneration: 1,
      apiEvolutions: [],
      apiPreEvolution: PokemonEvol(pokedexId: 17, name: 'Roucoups'),
    ),
    Pokemon(
      id: 19,
      pokedexId: 19,
      name: 'Rattata',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/19.png',
      stats: PokemonStats.mock(),
      apiTypes: [PokemonType(name: 'Normal', image: '')],
      apiGeneration: 1,
      apiEvolutions: [PokemonEvol(pokedexId: 20, name: 'Rattatac')],
      apiPreEvolution: null,
    ),
    Pokemon(
      id: 20,
      pokedexId: 20,
      name: 'Rattatac',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/20.png',
      stats: PokemonStats.mock(),
      apiTypes: [PokemonType(name: 'Normal', image: '')],
      apiGeneration: 1,
      apiEvolutions: [],
      apiPreEvolution: PokemonEvol(pokedexId: 19, name: 'Rattata'),
    ),
    Pokemon(
      id: 21,
      pokedexId: 175,
      name: 'Potimignon',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/175.png',
      stats: PokemonStats.mock(),
      apiTypes: [PokemonType(name: 'Fée', image: '')],
      apiGeneration: 2,
      apiEvolutions: [PokemonEvol(pokedexId: 176, name: 'Togetic')],
      apiPreEvolution: null,
    ),
    Pokemon(
      id: 22,
      pokedexId: 176,
      name: 'Togetic',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/176.png',
      stats: PokemonStats.mock(),
      apiTypes: [
        PokemonType(name: 'Fée', image: ''),
        PokemonType(name: 'Vol', image: ''),
      ],
      apiGeneration: 2,
      apiEvolutions: [PokemonEvol(pokedexId: 468, name: 'Togekiss')],
      apiPreEvolution: PokemonEvol(pokedexId: 175, name: 'Togepi'),
    ),
    Pokemon(
      id: 23,
      pokedexId: 468,
      name: 'Togekiss',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/468.png',
      stats: PokemonStats.mock(),
      apiTypes: [
        PokemonType(name: 'Fée', image: ''),
        PokemonType(name: 'Vol', image: ''),
      ],
      apiGeneration: 4,
      apiEvolutions: [],
      apiPreEvolution: PokemonEvol(pokedexId: 176, name: 'Togetic'),
    ),
    Pokemon(
      id: 24,
      pokedexId: 387,
      name: 'Tortipouss',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/387.png',
      stats: PokemonStats.mock(),
      apiTypes: [PokemonType(name: 'Plante', image: '')],
      apiGeneration: 4,
      apiEvolutions: [PokemonEvol(pokedexId: 388, name: 'Boskara')],
      apiPreEvolution: null,
    ),
    Pokemon(
      id: 25,
      pokedexId: 388,
      name: 'Boskara',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/388.png',
      stats: PokemonStats.mock(),
      apiTypes: [PokemonType(name: 'Plante', image: '')],
      apiGeneration: 4,
      apiEvolutions: [PokemonEvol(pokedexId: 389, name: 'Torterra')],
      apiPreEvolution: PokemonEvol(pokedexId: 387, name: 'Tortipouss'),
    ),
    Pokemon(
      id: 26,
      pokedexId: 389,
      name: 'Torterra',
      image:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/389.png',
      stats: PokemonStats.mock(),
      apiTypes: [
        PokemonType(name: 'Plante', image: ''),
        PokemonType(name: 'Sol', image: ''),
      ],
      apiGeneration: 4,
      apiEvolutions: [],
      apiPreEvolution: PokemonEvol(pokedexId: 388, name: 'Boskara'),
    ),
  ];
}

class PokemonRef {}
