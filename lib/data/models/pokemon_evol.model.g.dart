// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_evol.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonEvol _$PokemonEvolFromJson(Map<String, dynamic> json) => PokemonEvol(
  pokedexId: (json['pokedexIdd'] as num).toInt(),
  name: json['name'] as String,
);

Map<String, dynamic> _$PokemonEvolToJson(PokemonEvol instance) =>
    <String, dynamic>{'pokedexIdd': instance.pokedexId, 'name': instance.name};
