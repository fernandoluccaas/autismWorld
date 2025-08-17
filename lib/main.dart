import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/profile_provider.dart';
import 'screens/main_menu_screen.dart';
import 'screens/level_selection_screen.dart';
import 'screens/puzzle_game_screen.dart';
import 'screens/memory_game_screen.dart';
import 'screens/hangman_game_screen.dart';

void main() {
  runApp(
    // Envolvemos o App com o ChangeNotifierProvider
    ChangeNotifierProvider(
      create: (context) => ProfileProvider(),
      child: AutismWorldApp(),
    ),
  );
}

class AutismWorldApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MainMenu(),
      routes: _buildRoutes(),
      theme: ThemeData(
        fontFamily: 'WendyOne',
      ),
    );
  }

  // As rotas agora importam as telas de seus respectivos arquivos
  Map<String, WidgetBuilder> _buildRoutes() {
    final routes = {
      '/puzzle': (context) => PuzzleLevelSelection(),
      '/memory': (context) => MemoryGameLevelSelection(),
      '/hangman': (context) => HangmanGameLevelSelection(),
    };

    for (int i = 1; i <= 9; i++) {
      routes['/puzzle_level_$i'] = (context) => SlidingPuzzleGameScreen(level: i);
      routes['/memory_level_$i'] = (context) => MemoryGameScreen(level: i);
      routes['/hangman_level_$i'] = (context) => HangmanGameScreen(level: i);
    }

    return routes;
  }
}