import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../data/models/pokemon.model.dart';

class PokemonEvolution extends StatelessWidget {
  final Pokemon pokemon;

  const PokemonEvolution({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (pokemon.apiEvolutions.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              children: [
                SizedBox(
                  width: 100,
                  child: Text(pokemon.apiEvolutions.first.name),
                ),
                SizedBox(
                  width: 100,
                  child: Text(
                    style: TextStyle(fontWeight: FontWeight.bold),
                    '#${pokemon.apiEvolutions.first.pokedexId.toString().padLeft(3, '0')}',
                  ),
                ),
              ],
            ),
          ),
        ],
        if (pokemon.apiEvolutions.length >= 2) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              children: [
                SizedBox(
                  width: 100,
                  child: Text(pokemon.apiEvolutions[1].name),
                ),
                SizedBox(
                  width: 100,
                  child: Text(
                    style: TextStyle(fontWeight: FontWeight.bold),
                    '#${pokemon.apiEvolutions[1].pokedexId.toString().padLeft(3, '0')}',
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
