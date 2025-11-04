import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pokedex_app/data/models/pokemon_type.model.dart';

class PokemonStats extends StatelessWidget {
  final int value;

  const PokemonStats({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    double normalized = (value / 160).clamp(0.0, 1.0);
    // 255 est la stat max en général dans Pokémon, tu peux ajuster

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const SizedBox(width: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 150,
              child: LinearProgressIndicator(
                value: normalized,
                minHeight: 10,
                backgroundColor: Colors.grey[300],
                color: Colors.green,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
