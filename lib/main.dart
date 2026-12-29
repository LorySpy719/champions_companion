import 'package:material_ui/material_ui.dart';

import 'pages/home_page.dart';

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
