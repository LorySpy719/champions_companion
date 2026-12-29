import 'package:material_ui/material_ui.dart';

class TeamsPage extends StatefulWidget {
  const TeamsPage({super.key});

  @override
  State<TeamsPage> createState() => _TeamsPageState();
}

class _TeamsPageState extends State<TeamsPage> {
  final List<String> teams = [];

  Future<void> createTeam() async {
    final controller = TextEditingController();

    final teamName = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Nuova squadra'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: 'Nome della squadra',
              hintText: 'Es. Team competitivo',
            ),
            onSubmitted: (value) {
              Navigator.pop(context, value.trim());
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annulla'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(context, controller.text.trim());
              },
              child: const Text('Crea'),
            ),
          ],
        );
      },
    );

    controller.dispose();

    if (teamName != null && teamName.isNotEmpty && mounted) {
      setState(() {
        teams.add(teamName);
      });
    }
  }

  void deleteTeam(int index) {
    setState(() {
      teams.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Le mie squadre')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: createTeam,
        icon: const Icon(Icons.add),
        label: const Text('Nuova squadra'),
      ),
      body: teams.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.groups_outlined,
                      size: 72,
                      color: Color(0xFF26C6DA),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Nessuna squadra creata',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Crea la tua prima squadra competitiva.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white60),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: teams.length,
              itemBuilder: (context, index) {
                return Card(
                  color: const Color(0xFF1C2531),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const Icon(Icons.groups, color: Color(0xFF26C6DA)),
                    title: Text(teams[index]),
                    subtitle: const Text('0 Pokémon'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => deleteTeam(index),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
