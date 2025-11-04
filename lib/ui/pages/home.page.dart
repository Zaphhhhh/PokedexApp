import 'package:flutter/material.dart';
import 'package:pokedex_app/ui/pages/pokemon_details.page.dart';

import 'package:flutter_speed_dial/flutter_speed_dial.dart'; // Assurez-vous que le package est bien importé
import 'package:pokedex_app/ui/widgets/pokemon_type_card.widget.dart';

import '../../data/models/pokemon.model.dart';
import '../../data/models/pokemon_type.model.dart';
import '../widgets/pokemon_card.widget.dart';
import '../widgets/pokemon_type_bubble.widget.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  final pokemons = Pokemon.mockList();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Row(
          children: [
            Image.network(
              'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/501.png',
              height: 30,
            ),
            SizedBox(width: 10),
            Text('Pokédex App'),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Tous les Types',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              title: Text('Type Feu'),
              onTap: () {
                // Action pour le type Feu
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('Type Eau'),
              onTap: () {
                // Action pour le type Eau
                Navigator.pop(context);
              },
            ),
            // Ajoute d'autres types ici...
          ],
        ),
      ),
      body: FutureBuilder<List<Pokemon>>(
        // Spécifier le type du FutureBuilder pour plus de clarté
        future: Pokemon.getAll(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erreur: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucun Pokémon trouvé'));
          } else {
            // La conversion .map() n'est plus nécessaire,
            // snapshot.data est déjà une List<Pokemon>
            final List<Pokemon> pokemons = snapshot.data!;

            // Intégration de votre mise en page GridView personnalisée
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  childAspectRatio: 60 / 40, // largeur / hauteur
                ),
                itemCount: pokemons.length,
                itemBuilder: (context, index) {
                  final pokemon = pokemons[index];
                  return Center(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PokemonDetailsPage(pokemon: pokemon),
                          ),
                        );
                      },
                      child: SizedBox(
                        width: 180, // largeur fixe
                        child: PokemonCard(pokemon: pokemon),
                      ),
                    ),
                  );
                },
              ),
            );
          }
        },
      ),
      floatingActionButton: SpeedDial(
        icon: Icons.filter_list_rounded,
        activeIcon: Icons.close,
        backgroundColor: Color(0xFF2483B8),
        foregroundColor: Colors.white,
        overlayColor: Colors.black,
        overlayOpacity: 0.6,
        curve: Curves.easeIn,
        children: [
          SpeedDialChild(
            child: Icon(Icons.search, color: Colors.white),
            backgroundColor: Colors.blue,
            label: 'Rechercher',
            labelStyle: TextStyle(fontSize: 18.0),
            onTap: () => print('Ouvrir la recherche'),
          ),
          SpeedDialChild(
            child: Icon(Icons.catching_pokemon, color: Colors.white),
            backgroundColor: Colors.grey,
            label: 'Tous les types',
            labelStyle: TextStyle(fontSize: 18.0),
            onTap: () {
              showModalBottomSheet(
                context: context,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                isScrollControlled: true,
                builder: (BuildContext context) {
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      // pour que le modal s'adapte au contenu
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tous les Types',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 16, width: double.infinity),
                        Center(
                          child: Wrap(
                            spacing: 8,

                            runSpacing: 8,
                            children: [
                              PokemonTypeCard(
                                type: PokemonType(name: 'Feu', image: ''),
                              ),
                              PokemonTypeCard(
                                type: PokemonType(name: 'Eau', image: ''),
                              ),
                              PokemonTypeCard(
                                type: PokemonType(name: 'Plante', image: ''),
                              ),
                              PokemonTypeCard(
                                type: PokemonType(name: 'Électrik', image: ''),
                              ),
                              PokemonTypeCard(
                                type: PokemonType(name: 'Roche', image: ''),
                              ),
                              PokemonTypeCard(
                                type: PokemonType(name: 'Spectre', image: ''),
                              ),
                              PokemonTypeCard(
                                type: PokemonType(name: 'Acier', image: ''),
                              ),
                              PokemonTypeCard(
                                type: PokemonType(name: 'Dragon', image: ''),
                              ),
                              PokemonTypeCard(
                                type: PokemonType(name: 'Glace', image: ''),
                              ),
                              PokemonTypeCard(
                                type: PokemonType(name: 'Psy', image: ''),
                              ),
                              PokemonTypeCard(
                                type: PokemonType(name: 'Insecte', image: ''),
                              ),
                              PokemonTypeCard(
                                type: PokemonType(name: 'Combat', image: ''),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16),
                      ],
                    ),
                  );
                },
              );
            },
          ),
          SpeedDialChild(
            child: Icon(Icons.favorite, color: Colors.white),
            backgroundColor: Colors.pink,
            label: 'Favoris',
            labelStyle: TextStyle(fontSize: 18.0),
            onTap: () => print('Aller aux favoris'),
          ),
        ],
      ),
      // -----------------------------
    );
  }
}
