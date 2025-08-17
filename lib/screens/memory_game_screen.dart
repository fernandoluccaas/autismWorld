import 'package:flutter/material.dart';
import '../widgets/victory_dialog.dart';

class MemoryGameScreen extends StatelessWidget {
  final int level;

  MemoryGameScreen({required this.level});

  @override
  Widget build(BuildContext context) {
    final int rows = _getRowCount(level);
    final int columns = _getColumnCount(level);
    final int cardCount = _getCardCount(level);

    return Scaffold(
      appBar: AppBar(
        title: Text('Jogo da Memória - Nível $level'),
      ),
      body: Container(
        color: Colors.yellow,
        child: Center(
          child: MemoryBoard(
            rows: rows,
            columns: columns,
            cardCount: cardCount,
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
                          builder: (context) => MemoryGameScreen(level: level + 1),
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
          ),
        ),
      ),
    );
  }

  int _getRowCount(int level) {
    if (level == 1) return 2;
    if (level == 2) return 2;
    if (level <= 4) return 3;
    if (level <= 6) return 4;
    if (level <= 8) return 5;
    return 5;
  }

  int _getColumnCount(int level) {
    if (level == 1) return 2;
    if (level == 2) return 3;
    if (level <= 4) return 3;
    if (level <= 6) return 3;
    if (level <= 8) return 3;
    return 3;
  }

  int _getCardCount(int level) {
    if (level == 1) return 4;
    if (level == 2) return 6;
    if (level <= 4) return 8;
    if (level <= 6) return 12;
    if (level <= 8) return 12;
    return 12;
  }
}

class MemoryBoard extends StatefulWidget {
  final int rows;
  final int columns;
  final int cardCount;
  final VoidCallback onWin;

  MemoryBoard({required this.rows, required this.columns, required this.cardCount, required this.onWin});

  @override
  _MemoryBoardState createState() => _MemoryBoardState();
}

class _MemoryBoardState extends State<MemoryBoard> with SingleTickerProviderStateMixin {
  late List<int> _cards;
  List<int?> _flippedCards = [];
  bool _isLocked = false;
  int _moveCount = 0;
  late List<bool> _revealedCards;
  String cardBackImage = 'assets/card_back.png';
  late AnimationController _controller;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _initializeCards();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _initializeCards() {
    final int uniqueCardCount = widget.cardCount ~/ 2;
    _cards = List.generate(
      widget.cardCount,
      (index) => index % uniqueCardCount,
    )..shuffle();
    _revealedCards = List.filled(widget.cardCount, false);
  }

  void _flipCard(int index) {
    if (_isLocked || _revealedCards[index]) return;

    setState(() {
      _flippedCards.add(index);

      if (_flippedCards.length == 2) {
        _isLocked = true;
        _moveCount++;

        final firstCard = _flippedCards[0]!;
        final secondCard = _flippedCards[1]!;

        if (_cards[firstCard] == _cards[secondCard]) {
          _revealedCards[firstCard] = true;
          _revealedCards[secondCard] = true;
          _flippedCards.clear();
          _isLocked = false;

          _controller.forward(from: 0).then((_) {
            _controller.reverse();
          });

          if (_revealedCards.every((revealed) => revealed)) {
            widget.onWin();
          }
        } else {
          Future.delayed(Duration(seconds: 1), () {
            setState(() {
              _flippedCards.clear();
              _isLocked = false;
            });
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(top: 4.0),
          child: Center(
            child: Image.asset('assets/logo2.png', width: 125, height: 125),
          ),
        ),
        Container(
          padding: EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 4.0,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            'Jogadas: $_moveCount',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue),
          ),
        ),
        Expanded(
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: widget.columns,
              mainAxisSpacing: 8.0,
              crossAxisSpacing: 8.0,
              childAspectRatio: 1.0,
            ),
            padding: EdgeInsets.all(16.0),
            itemCount: widget.cardCount,
            itemBuilder: (context, index) {
              final isFlipped = _flippedCards.contains(index) || _revealedCards[index];
              return GestureDetector(
                onTap: () => _flipCard(index),
                child: ScaleTransition(
                  scale: isFlipped ? _pulseAnimation : AlwaysStoppedAnimation(1.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      border: Border.all(color: Colors.black, width: 1.5),
                    ),
                    child: Center(
                      child: AnimatedSwitcher(
                        duration: Duration(milliseconds: 300),
                        child: isFlipped
                            ? Image.asset(
                                'assets/memory_images/memory_${_cards[index]}.png',
                                fit: BoxFit.cover,
                                key: ValueKey<int>(_cards[index]),
                              )
                            : Image.asset(
                                cardBackImage,
                                fit: BoxFit.cover,
                                key: ValueKey<String>('cardBack'),
                              ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}