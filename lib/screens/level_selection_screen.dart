import 'dart:ui' as ui;
import 'package:flutter/material.dart';

class LevelSelectionScreen extends StatelessWidget {
  final String title;
  final Color buttonColor;
  final Function(int) onLevelSelected;

  LevelSelectionScreen({required this.title, required this.buttonColor, required this.onLevelSelected});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            Text(
              'Nível do Jogo',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: buttonColor,
              ),
            ),
            SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: 9,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => onLevelSelected(index + 1),
                  child: Container(
                    decoration: BoxDecoration(
                      color: buttonColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class PuzzleLevelSelection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LevelSelectionScreen(
      title: 'Quebra-cabeça',
      buttonColor: Colors.red,
      onLevelSelected: (level) {
        Navigator.pushNamed(context, '/puzzle_level_$level');
      },
    );
  }
}

class MemoryGameLevelSelection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LevelSelectionScreen(
      title: 'Jogo da Memória',
      buttonColor: ui.Color.fromARGB(255, 185, 169, 22),
      onLevelSelected: (level) {
        Navigator.pushNamed(context, '/memory_level_$level');
      },
    );
  }
}

class HangmanGameLevelSelection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LevelSelectionScreen(
      title: 'Jogo da Forca',
      buttonColor: const ui.Color.fromARGB(255, 93, 5, 116),
      onLevelSelected: (level) {
        Navigator.pushNamed(context, '/hangman_level_$level');
      },
    );
  }
}