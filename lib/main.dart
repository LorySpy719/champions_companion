import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ChampionsCompanionApp());
}

class ChampionsCompanionApp extends StatelessWidget {
  const ChampionsCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pokémon Champions Companion',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF26C6DA),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF10151D),
      ),
      home: const HomePage(),
    );
  }
}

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
                  // HEADER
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

                  // SEARCH BAR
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

                  // BATTLE FORMAT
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

                  // SEARCH RESULT
                  if (pokemonName.isEmpty)
                    _buildWelcome()
                  else
                    _buildPokemonCard(),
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

  Widget _buildPokemonCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF1C2531),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                pokemonName.toUpperCase(),
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Formato: $battleFormat',
                style: const TextStyle(color: Color(0xFF26C6DA)),
              ),
              const SizedBox(height: 16),
              const Text(
                'La scheda verrà popolata collegando i dati competitivi.',
                style: TextStyle(color: Colors.white60),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        _buildDataSection(
          'Top 3 SP Spreads',
          'Le tre distribuzioni di punti statistica più utilizzate.',
          Icons.bar_chart,
        ),

        _buildDataSection(
          'Top 5 Mosse più utilizzate',
          'Le mosse più utilizzate e le relative percentuali.',
          Icons.flash_on,
        ),

        _buildDataSection(
          'Top 3 Strumenti',
          'Gli strumenti tenuti più utilizzati.',
          Icons.backpack,
        ),

        const SizedBox(height: 12),

        const Text(
          'I dati statistici non sono ancora collegati.',
          style: TextStyle(color: Colors.white38, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildDataSection(String title, String description, IconData icon) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1C2531),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF26C6DA), size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  description,
                  style: const TextStyle(color: Colors.white54, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
