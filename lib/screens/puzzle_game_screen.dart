import 'package:flutter/material.dart';
import '../widgets/victory_dialog.dart';
import '../widgets/puzzle_piece.dart';

class SlidingPuzzleGameScreen extends StatelessWidget {
  final int level;

  SlidingPuzzleGameScreen({
    Key? key,
    required this.level,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _SlidingPuzzleGameScreenStateful(level: level);
  }
}

class _SlidingPuzzleGameScreenStateful extends StatefulWidget {
  final int level;

  _SlidingPuzzleGameScreenStateful({required this.level});

  @override
  __SlidingPuzzleGameScreenStatefulState createState() =>
      __SlidingPuzzleGameScreenStatefulState();
}

class __SlidingPuzzleGameScreenStatefulState
    extends State<_SlidingPuzzleGameScreenStateful> {
  late int gridSize;
  late double pieceSize;
  late List<int> pieceOrder;
  late int emptyIndex;
  bool isSolved = false;
  int _moveCount = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    gridSize = _getGridSize(widget.level);
    pieceSize = MediaQuery.of(context).size.width / gridSize;
    _initializeBoard();
  }

  void _initializeBoard() {
    int totalPieces = gridSize * gridSize;
    pieceOrder = List.generate(totalPieces, (index) => index);
    emptyIndex = totalPieces - 1;
    pieceOrder.removeAt(emptyIndex);
    pieceOrder.shuffle();
    pieceOrder.add(emptyIndex);
  }

  void _movePiece(int index) {
    if (_isAdjacent(index, emptyIndex)) {
      setState(() {
        Future.delayed(Duration(milliseconds: 200), () {
          setState(() {
            pieceOrder[emptyIndex] = pieceOrder[index];
            pieceOrder[index] = gridSize * gridSize - 1;
            emptyIndex = index;
            _moveCount++;

            if (_isSolved()) {
              isSolved = true;
              _showVictoryDialog();
            }
          });
        });
      });
    }
  }

  bool _isAdjacent(int index1, int index2) {
    int row1 = index1 ~/ gridSize;
    int col1 = index1 % gridSize;
    int row2 = index2 ~/ gridSize;
    int col2 = index2 % gridSize;
    return (row1 == row2 && (col1 - col2).abs() == 1) ||
           (col1 == col2 && (row1 - row2).abs() == 1);
  }

  bool _isSolved() {
    for (int i = 0; i < pieceOrder.length; i++) {
      if (pieceOrder[i] != i) return false;
    }
    return true;
  }

  void _showVictoryDialog() {
    showDialog(
      context: context,
      builder: (context) => VictoryDialog(
        onNextLevel: () {
          Navigator.of(context).pop();
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => SlidingPuzzleGameScreen(level: widget.level + 1),
            ),
          );
        },
        onExit: () {
          Navigator.of(context).pop();
          Navigator.of(context).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nível ${widget.level}'),
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 8.0),
            child: Center(
              child: Image.asset('assets/logo1.png', width: 150, height: 150),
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
          SizedBox(height: 16.0),
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                padding: EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.brown, width: 8),
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.brown[100],
                ),
                child: SizedBox(
                  width: pieceSize * gridSize,
                  height: pieceSize * gridSize - 50,
                  child: SlidingPuzzleBoard(
                    pieceSize: pieceSize,
                    gridSize: gridSize,
                    pieceOrder: pieceOrder,
                    emptyIndex: emptyIndex,
                    onPieceMove: _movePiece,
                    imagePath: 'assets/puzzle_images/puzzle_${widget.level}.png',
                    showNumbers: true,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  int _getGridSize(int level) {
    if (level <= 3) return 3;
    if (level <= 6) return 4;
    return 5;
  }
}

class SlidingPuzzleBoard extends StatelessWidget {
  final double pieceSize;
  final int gridSize;
  final List<int> pieceOrder;
  final int emptyIndex;
  final Function(int) onPieceMove;
  final String imagePath;
  final bool showNumbers;

  SlidingPuzzleBoard({
    required this.pieceSize,
    required this.gridSize,
    required this.pieceOrder,
    required this.emptyIndex,
    required this.onPieceMove,
    required this.imagePath,
    required this.showNumbers,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: gridSize,
        childAspectRatio: 1,
      ),
      itemCount: gridSize * gridSize,
      itemBuilder: (context, index) {
        if (index == emptyIndex) {
          return Container();
        }
        return GestureDetector(
          onTap: () => onPieceMove(index),
          child: PuzzlePiece(
            size: pieceSize,
            imagePath: imagePath,
            index: pieceOrder[index],
            gridSize: gridSize,
            showNumber: showNumbers,
            number: pieceOrder[index],
          ),
        );
      },
    );
  }
}