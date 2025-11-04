import 'package:flutter/cupertino.dart';

import '../../data/models/pokemon.model.dart';

class PokemonDetailsAppbar extends StatelessWidget {
  final Pokemon pokemon;

  const PokemonDetailsAppbar({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Image.network(
          pokemon.image,
          height: 200,
          width: 200,
          fit: BoxFit.contain,
        ),
      ],
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(250);
}
