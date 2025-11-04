import 'package:flutter/material.dart';
import 'package:pokedex_app/ui/widgets/pokemon_details_appbar.widget.dart';
import 'package:pokedex_app/ui/widgets/pokemon_evolution.widget.dart';
import 'package:pokedex_app/ui/widgets/pokemon_stats.widget.dart';
import 'package:pokedex_app/ui/widgets/pokemon_type_bubble.widget.dart';

import 'package:flutter_animate/flutter_animate.dart';
import '../../data/models/pokemon.model.dart';

class PokemonDetailsPage extends StatefulWidget {
  final Pokemon pokemon;

  const PokemonDetailsPage({super.key, required this.pokemon});

  @override
  State<PokemonDetailsPage> createState() => _PokemonDetailsPageState();
}

class _PokemonDetailsPageState extends State<PokemonDetailsPage> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final pokemon = widget.pokemon;
    return Scaffold(
      backgroundColor: Color(0xFF95DBC0),
      /*backgroundColor: const Color(0xFF95DBC0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFFFF).withValues(alpha: 0),
      ),*/
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            backgroundColor: const Color(0xFF95DBC0),
            leading: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [const BackButton()],
            ),
            actions: [
              IconButton(
                icon: Icon(
                  _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: Colors.red,
                ),
                onPressed: () {
                  setState(() {
                    _isFavorite = !_isFavorite;
                  });
                },
              ),
            ],

            centerTitle: true,
            pinned: true,
            expandedHeight: 250.0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                child: Padding(
                  padding: EdgeInsets.only(top: 50),
                  child:
                      Image.network(
                        pokemon.image,
                        height: 200,
                        width: 200,
                        fit: BoxFit.contain,
                      ).animate().shake(
                        duration: 1.seconds,
                        offset: const Offset(1, 0),
                      ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(vertical: 0),
            sliver: SliverToBoxAdapter(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height - 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(37),
                      color: const Color(0xFFFFFFFF),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        Text(
                          pokemon.name,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '#${pokemon.id.toString().padLeft(3, '0')}',
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            PokemonTypeBubble(type: pokemon.apiTypes.first),

                            if (pokemon.apiTypes.length > 1) ...[
                              const SizedBox(width: 5),
                              PokemonTypeBubble(type: pokemon.apiTypes[1]),
                            ] else
                              ...[],
                          ],
                        ),
                        SizedBox(height: 15),
                        Divider(
                          color: Color(0xFF95DBC0),
                          thickness: 2,
                          indent: 20,
                          endIndent: 20,
                        ),
                        SizedBox(height: 15),
                        Text(
                          'Statistiques',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 15),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  SizedBox(width: 60, child: Text('HP')),
                                  SizedBox(width: 10),
                                  Text(
                                    pokemon.stats.hp.toString().padLeft(3, '0'),
                                  ),
                                  SizedBox(width: 50),
                                  PokemonStats(value: pokemon.stats.hp),
                                ],
                              ),

                              Row(
                                children: [
                                  SizedBox(width: 60, child: Text('Attaque')),
                                  SizedBox(width: 10),
                                  Text(
                                    pokemon.stats.attack.toString().padLeft(
                                      3,
                                      '0',
                                    ),
                                  ),
                                  SizedBox(width: 50),
                                  PokemonStats(value: pokemon.stats.attack),
                                ],
                              ),

                              Row(
                                children: [
                                  SizedBox(width: 60, child: Text('Défense')),
                                  SizedBox(width: 10),
                                  Text(
                                    pokemon.stats.defense.toString().padLeft(
                                      3,
                                      '0',
                                    ),
                                  ),
                                  SizedBox(width: 50),
                                  PokemonStats(value: pokemon.stats.defense),
                                ],
                              ),

                              Row(
                                children: [
                                  SizedBox(width: 60, child: Text('Atq.spé.')),
                                  SizedBox(width: 10),
                                  Text(
                                    pokemon.stats.specialAttack
                                        .toString()
                                        .padLeft(3, '0'),
                                  ),
                                  SizedBox(width: 50),
                                  PokemonStats(
                                    value: pokemon.stats.specialAttack,
                                  ),
                                ],
                              ),

                              Row(
                                children: [
                                  SizedBox(width: 60, child: Text('Déf.spé.')),
                                  SizedBox(width: 10),
                                  Text(
                                    pokemon.stats.specialDefense
                                        .toString()
                                        .padLeft(3, '0'),
                                  ),
                                  SizedBox(width: 50),
                                  PokemonStats(
                                    value: pokemon.stats.specialDefense,
                                  ),
                                ],
                              ),

                              Row(
                                children: [
                                  SizedBox(width: 60, child: Text('Vitesse')),
                                  SizedBox(width: 10),
                                  Text(
                                    pokemon.stats.speed.toString().padLeft(
                                      3,
                                      '0',
                                    ),
                                  ),
                                  SizedBox(width: 50),
                                  PokemonStats(value: pokemon.stats.speed),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 15),
                        if (pokemon.apiEvolutions.isNotEmpty) ...[
                          Divider(
                            color: Color(0xFF95DBC0),
                            thickness: 2,
                            indent: 20,
                            endIndent: 20,
                          ),
                          SizedBox(height: 15),

                          Text(
                            'Evolutions',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 15),

                          PokemonEvolution(pokemon: pokemon),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
