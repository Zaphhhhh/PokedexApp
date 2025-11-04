import 'package:json_annotation/json_annotation.dart';

part 'pokemon_type.model.g.dart';

@JsonSerializable()
class PokemonType {
  const PokemonType({required this.name, required this.image});

  final String name;
  final String image;

  factory PokemonType.fromJson(Map<String, dynamic> json) =>
      _$PokemonTypeFromJson(json);

  static PokemonType mock() => const PokemonType(
    name: 'mockType',
    image: 'https://[...]/type-artwork/1.png',
  );
}
