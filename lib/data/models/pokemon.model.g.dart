// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Pokemon _$PokemonFromJson(Map<String, dynamic> json) => Pokemon(
  id: (json['id'] as num).toInt(),
  pokedexId: (json['pokedexId'] as num).toInt(),
  name: json['name'] as String,
  image: json['image'] as String,
  stats: PokemonStats.fromJson(json['stats'] as Map<String, dynamic>),
  apiTypes: (json['apiTypes'] as List<dynamic>)
      .map((e) => PokemonType.fromJson(e as Map<String, dynamic>))
      .toList(),
  apiGeneration: (json['apiGeneration'] as num).toInt(),
  apiEvolutions: (json['apiEvolutions'] as List<dynamic>)
      .map((e) => PokemonEvol.fromJson(e as Map<String, dynamic>))
      .toList(),
  apiPreEvolution: json['apiPreEvolution'] == null
      ? null
      : PokemonEvol.fromJson(json['apiPreEvolution'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PokemonToJson(Pokemon instance) => <String, dynamic>{
  'id': instance.id,
  'pokedexId': instance.pokedexId,
  'name': instance.name,
  'image': instance.image,
  'stats': instance.stats,
  'apiTypes': instance.apiTypes,
  'apiGeneration': instance.apiGeneration,
  'apiEvolutions': instance.apiEvolutions,
  'apiPreEvolution': instance.apiPreEvolution,
};
