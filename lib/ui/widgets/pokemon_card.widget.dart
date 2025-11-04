import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pokedex_app/ui/widgets/pokemon_type_bubble.widget.dart';

import '../../data/models/pokemon.model.dart';
import '../../data/models/pokemon_type.model.dart';

class PokemonCard extends StatelessWidget {
  final Pokemon pokemon;

  const PokemonCard({super.key, required this.pokemon});

  Color getCardColorForType(String typeName) {
    switch (typeName.toLowerCase()) {
      case 'grass':
        return const Color(0xFF9BCC50); // vert clair
      case 'poison':
        return const Color(0xFFC183C1); // violet doux
      case 'fire':
        return const Color(0xFFFFA756); // orange pastel
      case 'water':
        return const Color(0xFF58ABF6); // bleu clair
      case 'bug':
        return const Color(0xFF8BE574); // vert tendre
      case 'flying':
        return const Color(0xFF93B2C7); // bleu gris clair
      case 'normal':
        return const Color(0xFFB5B9C4); // gris clair
      case 'ground':
        return const Color(0xFFCA8179); // terre cuite
      case 'rock':
        return const Color(0xFFD4C294); // beige doux
      case 'ghost':
        return const Color(0xFF8571BE); // lavande
      case 'steel':
        return const Color(0xFF417D9A); // bleu gris doux
      case 'electric':
        return const Color(0xFFF2CB55); // jaune pastel
      case 'ice':
        return const Color(0xFF91D8DF); // bleu glacé
      case 'psychic':
        return const Color(0xFFEA5D60); // rose doux
      case 'fighting':
        return const Color(0xFFD3425F); // rouge clair
      default:
        return const Color(0xFFA8A77A); // gris par défaut
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      height: 130,
      child: Container(
        decoration: BoxDecoration(
          color: getCardColorForType(pokemon.apiTypes.first.name),
          borderRadius: BorderRadius.circular(25),
        ),

        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(
                  width: 100,
                  height: 20,
                  child: Text(
                    pokemon.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontFamily: 'Roboto',
                    ),
                  ),
                ),
                SizedBox(
                  width: 40,
                  height: 20,
                  child: Text(
                    pokemon.id.toString().padLeft(3, '0'),
                    style: TextStyle(
                      color: Color(0xFFFFFFFF).withValues(alpha: 0.5),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Roboto',
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Column(
                  children: [
                    SizedBox(
                      height: 30,
                      width: 80,
                      child: PokemonTypeBubble(type: pokemon.apiTypes.first),
                    ),
                    SizedBox(height: 2),
                    if (pokemon.apiTypes.length > 1) ...[
                      const SizedBox(height: 2),
                      PokemonTypeBubble(type: pokemon.apiTypes[1]),
                    ] else ...[
                      const SizedBox(height: 30),
                    ],
                  ],
                ),
                Expanded(
                  child: SizedBox(
                    height: 70, // limite la hauteur
                    child: Image.network(pokemon.image, fit: BoxFit.contain),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
