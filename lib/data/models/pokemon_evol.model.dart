import 'package:json_annotation/json_annotation.dart';

part 'pokemon_evol.model.g.dart';

@JsonSerializable()
class PokemonEvol {
  factory PokemonEvol.fromJson(Map<String, dynamic> json) =>
      _$PokemonEvolFromJson(json);

  const PokemonEvol({required this.pokedexId, required this.name});

  @JsonKey(name: 'pokedexIdd')
  final int pokedexId;
  final String name;

  static PokemonEvol mock() =>
      const PokemonEvol(pokedexId: 999, name: 'mockEvolName');
}
