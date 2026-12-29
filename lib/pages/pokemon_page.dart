import 'package:material_ui/material_ui.dart';

class PokemonPage extends StatefulWidget {
  final String pokemonName;
  final String battleFormat;

  const PokemonPage({
    super.key,
    required this.pokemonName,
    required this.battleFormat,
  });

  @override
  State<PokemonPage> createState() => _PokemonPageState();
}

class _PokemonPageState extends State<PokemonPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scheda Pokémon')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  const Icon(
                    Icons.catching_pokemon,
                    size: 100,
                    color: Color(0xFF26C6DA),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.pokemonName.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Formato: ${widget.battleFormat}',
                    style: const TextStyle(color: Color(0xFF26C6DA)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            _buildSection(
              'Top 3 SP Spreads',
              'Distribuzioni dei punti statistica',
              Icons.bar_chart,
            ),

            _buildSection(
              'Top 5 Mosse',
              'Mosse più utilizzate',
              Icons.flash_on,
            ),

            _buildSection(
              'Top 3 Strumenti',
              'Strumenti tenuti più utilizzati',
              Icons.backpack,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String description, IconData icon) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1C2531),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Icon(icon, size: 30, color: const Color(0xFF26C6DA)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  description,
                  style: const TextStyle(color: Colors.white54),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Dati in attesa di collegamento',
                  style: TextStyle(color: Colors.white38, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
