// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_stats.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonStats _$PokemonStatsFromJson(Map<String, dynamic> json) => PokemonStats(
  hp: (json['hp'] as num).toInt(),
  attack: (json['attack'] as num).toInt(),
  defense: (json['defense'] as num).toInt(),
  specialAttack: (json['special_attack'] as num).toInt(),
  specialDefense: (json['special_defense'] as num).toInt(),
  speed: (json['speed'] as num).toInt(),
);

Map<String, dynamic> _$PokemonStatsToJson(PokemonStats instance) =>
    <String, dynamic>{
      'hp': instance.hp,
      'attack': instance.attack,
      'defense': instance.defense,
      'special_attack': instance.specialAttack,
      'special_defense': instance.specialDefense,
      'speed': instance.speed,
    };
