import 'package:material_ui/material_ui.dart';

import 'teams_page.dart';
import 'pokemon_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();

  String pokemonName = '';
  String battleFormat = 'Singolo';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void openPokemonPage() {
    if (pokemonName.isEmpty) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) =>
            PokemonPage(pokemonName: pokemonName, battleFormat: battleFormat),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 850),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.catching_pokemon,
                        color: Color(0xFF26C6DA),
                        size: 42,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'CHAMPIONS COMPANION',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                            Text(
                              'Competitive Pokémon reference',
                              style: TextStyle(color: Colors.white54),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Le mie squadre',
                        icon: const Icon(
                          Icons.groups_outlined,
                          color: Color(0xFF26C6DA),
                        ),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const TeamsPage(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 36),

                  const Text(
                    'Cerca un Pokémon',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Consulta statistiche e dati competitivi.',
                    style: TextStyle(color: Colors.white60),
                  ),

                  const SizedBox(height: 20),

                  TextField(
                    controller: searchController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (value) {
                      setState(() {
                        pokemonName = value.trim();
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Es. Garchomp, Charizard...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.arrow_forward),
                        onPressed: () {
                          setState(() {
                            pokemonName = searchController.text.trim();
                          });
                        },
                      ),
                      filled: true,
                      fillColor: const Color(0xFF1C2531),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  const Text(
                    'Formato di lotta',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 12),

                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(
                        value: 'Singolo',
                        label: Text('Singolo'),
                        icon: Icon(Icons.person),
                      ),
                      ButtonSegment(
                        value: 'Doppio',
                        label: Text('Doppio'),
                        icon: Icon(Icons.people),
                      ),
                    ],
                    selected: {battleFormat},
                    onSelectionChanged: (selection) {
                      setState(() {
                        battleFormat = selection.first;
                      });
                    },
                  ),

                  const SizedBox(height: 32),

                  _buildWelcome(),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: openPokemonPage,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Apri scheda Pokémon'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcome() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFF1C2531),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white10),
      ),
      child: const Column(
        children: [
          Icon(Icons.catching_pokemon, size: 64, color: Color(0xFF26C6DA)),
          SizedBox(height: 16),
          Text(
            'Pronto per la battaglia?',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Cerca un Pokémon per consultare i suoi dati competitivi.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white60),
          ),
        ],
      ),
    );
  }
}
