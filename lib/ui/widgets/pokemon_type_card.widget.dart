import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pokedex_app/data/models/pokemon_type.model.dart';

class PokemonTypeCard extends StatelessWidget {
  final PokemonType type;

  const PokemonTypeCard({super.key, required PokemonType this.type});

  Color getBubbleColorForType(String typeName) {
    switch (typeName.toLowerCase()) {
      case 'grass':
        return const Color(0xFF63BC5A); // vert vif
      case 'poison':
        return const Color(0xFFB567CE); // violet moyen
      case 'fire':
        return const Color(0xFFFF9741); // orange feu
      case 'water':
        return const Color(0xFF4A90DD); // bleu fort
      case 'bug':
        return const Color(0xFF8BD674); // vert clair
      case 'flying':
        return const Color(0xFF89AAE3); // bleu ciel
      case 'normal':
        return const Color(0xFF919AA2); // gris neutre
      case 'ground':
        return const Color(0xFFD97845); // marron rouge
      case 'rock':
        return const Color(0xFFC5B78C); // beige pierre
      case 'ghost':
        return const Color(0xFF556AAE); // violet foncé
      case 'steel':
        return const Color(0xFF5A8EA2); // bleu acier
      case 'electric':
        return const Color(0xFFF2D94E); // jaune fort
      case 'ice':
        return const Color(0xFF73CEC0); // turquoise
      case 'psychic':
        return const Color(0xFFFA7179); // rose clair
      case 'fighting':
        return const Color(0xFFCE416B); // rouge framboise
      default:
        return Colors.black26;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 150,
      decoration: BoxDecoration(
        color: getBubbleColorForType(type.name),
        borderRadius: BorderRadius.circular(25),
      ),

      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 7),
      child: Center(
        child: Column(
          children: [
            Text(
              type.name,
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
            Image.network(
              'https://static.wikia.nocookie.net/pokemongo/images/0/05/Poison.png',
              fit: BoxFit.contain,
              height: 60,
            ),
          ],
        ),
      ),
    );
  }
}
