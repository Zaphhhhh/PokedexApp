import 'package:json_annotation/json_annotation.dart';

part 'pokemon_stats.model.g.dart';

@JsonSerializable()
class PokemonStats {
  const PokemonStats({
    required this.hp,
    required this.attack,
    required this.defense,
    required this.specialAttack,
    required this.specialDefense,
    required this.speed,
  });

  final int hp;
  final int attack;
  final int defense;
  @JsonKey(name: 'special_attack')
  final int specialAttack;
  @JsonKey(name: 'special_defense')
  final int specialDefense;
  final int speed;

  factory PokemonStats.fromJson(Map<String, dynamic> json) =>
      _$PokemonStatsFromJson(json);

  static PokemonStats mock() => const PokemonStats(
    hp: 120,
    attack: 80,
    defense: 50,
    specialAttack: 60,
    specialDefense: 65,
    speed: 80,
  );
}
