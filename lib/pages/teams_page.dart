import 'package:material_ui/material_ui.dart';

import '../services/database_service.dart';

class TeamsPage extends StatefulWidget {
  const TeamsPage({super.key});

  @override
  State<TeamsPage> createState() => _TeamsPageState();
}

class _TeamsPageState extends State<TeamsPage> {
  List<Map<String, dynamic>> teams = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadTeams();
  }

  Future<void> loadTeams() async {
    try {
      final result = await DatabaseService.instance.getTeams();

      if (!mounted) return;

      setState(() {
        teams = result;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Errore database: $error')));
    }
  }

  Future<void> createTeam() async {
    String teamName = '';

    final result = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Nuova squadra'),
          content: TextField(
            autofocus: true,
            decoration: const InputDecoration(
              labelText: 'Nome della squadra',
              hintText: 'Es. Team competitivo',
            ),
            onChanged: (value) {
              teamName = value.trim();
            },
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
                Navigator.pop(context, teamName);
              },
              child: const Text('Crea'),
            ),
          ],
        );
      },
    );

    if (result == null || result.isEmpty || !mounted) {
      return;
    }

    try {
      await DatabaseService.instance.createTeam(result);
      await loadTeams();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Impossibile creare la squadra: $error')),
      );
    }
  }

  Future<void> deleteTeam(int id) async {
    try {
      await DatabaseService.instance.deleteTeam(id);
      await loadTeams();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Impossibile eliminare la squadra: $error')),
      );
    }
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
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : teams.isEmpty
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
                final team = teams[index];

                return Card(
                  color: const Color(0xFF1C2531),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const Icon(Icons.groups, color: Color(0xFF26C6DA)),
                    title: Text(team['name']),
                    subtitle: const Text('0 Pokémon'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => deleteTeam(team['id'] as int),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
