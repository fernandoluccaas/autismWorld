import 'dart:math';
import 'package:flutter/material.dart'; // AQUI ESTÁ A CORREÇÃO
import '../widgets/victory_dialog.dart';
import '../data/game_data.dart';

// O restante do arquivo está 100% correto e não precisa de alterações.

class HangmanGameScreen extends StatefulWidget {
  final int level;

  HangmanGameScreen({required this.level});

  @override
  State<HangmanGameScreen> createState() => _HangmanGameScreenState();
}

class _HangmanGameScreenState extends State<HangmanGameScreen> {
  late String word;
  late String theme;

  @override
  void initState() {
    super.initState();
    _resetGame();
  }

  void _resetGame() {
    setState(() {
      word = HangmanData.getWordForLevel(widget.level);
      theme = HangmanData.getThemeForLevel(widget.level);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF5A1EA3),
      appBar: AppBar(
        title: Text('Nível ${widget.level}: $theme'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          Center(
            child: Text(
              theme,
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ),
          Expanded(
            flex: 3,
            child: Center(
              child: HangmanBoard(
                word: word,
                onWin: () {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (BuildContext context) {
                      return VictoryDialog(
                        onNextLevel: () {
                          Navigator.pop(context);
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  HangmanGameScreen(level: widget.level + 1),
                            ),
                          );
                        },
                        onExit: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                      );
                    },
                  );
                },
                onTryAgain: _resetGame,
              ),
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

class HangmanBoard extends StatefulWidget {
  final String word;
  final VoidCallback onWin;
  final VoidCallback onTryAgain;

  HangmanBoard({
    required this.word,
    required this.onWin,
    required this.onTryAgain,
  });

  @override
  HangmanBoardState createState() => HangmanBoardState();
}

class HangmanBoardState extends State<HangmanBoard> {
  late List<String> _displayedLetters;
  int _wrongGuesses = 0;
  final int _maxWrongGuesses = 6;
  final List<String> _forcaImages = [
    'assets/forca_images/base.png', 'assets/forca_images/parte1.png',
    'assets/forca_images/parte2.png', 'assets/forca_images/parte3.png',
    'assets/forca_images/parte4.png', 'assets/forca_images/parte5.png',
    'assets/forca_images/parte6.png',
  ];
  Set<String> _guessedLetters = Set<String>();

  @override
  void initState() {
    super.initState();
    _initializeGame();
  }

  @override
  void didUpdateWidget(covariant HangmanBoard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.word != oldWidget.word) {
      _initializeGame();
    }
  }

  void _initializeGame() {
    setState(() {
      _displayedLetters = List<String>.filled(widget.word.length, "_");
      _wrongGuesses = 0;
      _guessedLetters.clear();
    });
  }

  void guessLetter(String letter) {
    if (_guessedLetters.contains(letter)) return;

    setState(() {
      _guessedLetters.add(letter);

      if (widget.word.contains(letter)) {
        for (int i = 0; i < widget.word.length; i++) {
          if (widget.word[i] == letter) {
            _displayedLetters[i] = letter;
          }
        }
        if (!_displayedLetters.contains("_")) {
          widget.onWin();
        }
      } else {
        _wrongGuesses++;
        if (_wrongGuesses >= _maxWrongGuesses) {
          _showGameOverDialog();
        }
      }
    });
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.orange[300],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          title: Center(
              child: Text('Game Over!',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold))),
          content: Text('Você perdeu! A palavra era: ${widget.word}',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 20)),
          actions: <Widget>[
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton(
                    style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                        backgroundColor: Colors.redAccent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18))),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    child: Text('Sair',
                        style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                  SizedBox(height: 10),
                  TextButton(
                    style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                        backgroundColor: Colors.greenAccent[700],
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18))),
                    onPressed: () {
                      Navigator.pop(context);
                      widget.onTryAgain();
                    },
                    child: Text('Tentar Novamente',
                        style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20),
        Stack(
          alignment: Alignment.center,
          children: _getForcaImages().map((image) {
            return Image.asset(image, height: 250);
          }).toList(),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _displayedLetters
              .map((letter) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4.0),
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(5)),
                    child: Center(
                        child: Text(letter.toUpperCase(),
                            style:
                                TextStyle(fontSize: 24, color: Colors.black))),
                  ))
              .toList(),
        ),
        SizedBox(height: 20),
        Text('Erros: $_wrongGuesses / $_maxWrongGuesses',
            style: TextStyle(color: Colors.white)),
        SizedBox(height: 20),
        Expanded(child: _buildKeyboard()),
      ],
    );
  }

  List<String> _getForcaImages() {
    List<String> images = ['assets/forca_images/base.png'];
    for (int i = 0; i < _wrongGuesses; i++) {
      if (i < _forcaImages.length - 1) {
        images.add(_forcaImages[i + 1]);
      }
    }
    return images;
  }

  Widget _buildKeyboard() {
    final List<String> alphabet = 'abcdefghijklmnopqrstuvwxyz'.split('');
    final List<String> accent_alphabet = 'ç'.split('');
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7,
          crossAxisSpacing: 8.0,
          mainAxisSpacing: 8.0,
        ),
        itemCount: alphabet.length + accent_alphabet.length,
        itemBuilder: (context, index) {
          final String letter = (index < alphabet.length) ? alphabet[index] : accent_alphabet[index - alphabet.length];
          final bool isGuessed = _guessedLetters.contains(letter);
          return ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isGuessed ? Colors.grey : Colors.lightBlueAccent,
              textStyle: TextStyle(color: Colors.white),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5)),
              padding: EdgeInsets.symmetric(vertical: 15),
            ),
            onPressed: isGuessed ? null : () => guessLetter(letter),
            child: Text(letter.toUpperCase(), style: TextStyle(fontSize: 18)),
          );
        },
      ),
    );
  }
}