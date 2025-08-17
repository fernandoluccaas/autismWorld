import 'package:flutter/material.dart';

class PuzzlePiece extends StatelessWidget {
  final double size;
  final String imagePath;
  final int index;
  final int gridSize;
  final bool showNumber;
  final int number;

  PuzzlePiece({
    required this.size,
    required this.imagePath,
    required this.index,
    required this.gridSize,
    required this.showNumber,
    required this.number,
  });

  @override
  Widget build(BuildContext context) {
    int row = index ~/ gridSize;
    int col = index % gridSize;

    return Stack(
      children: [
        Positioned(
          left: -col * size,
          top: -row * size,
          child: Container(
            width: size * gridSize,
            height: size * gridSize,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
                alignment: Alignment(
                  -1 + 2 * (col / (gridSize - 1)),
                  -1 + 2 * (row / (gridSize - 1)),
                ),
              ),
              border: Border.all(color: Colors.black),
            ),
          ),
        ),
        if (showNumber)
          Positioned(
            top: 5,
            left: 5,
            child: Text(
              '$number',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    blurRadius: 2.0,
                    color: Colors.black,
                    offset: Offset(1.0, 1.0),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}