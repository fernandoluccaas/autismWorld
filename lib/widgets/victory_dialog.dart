import 'package:flutter/material.dart';

class VictoryDialog extends StatelessWidget {
  final VoidCallback onNextLevel;
  final VoidCallback onExit;

  VictoryDialog({required this.onNextLevel, required this.onExit});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/logo.png',
            height: 100,
          ),
          SizedBox(height: 10),
          Text(
            'VITÓRIA!',
            style: TextStyle(
              fontSize: 28,
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          Image.asset(
            'assets/victory_image.png',
            height: 100,
          ),
          SizedBox(height: 40),
          ElevatedButton(
            onPressed: onNextLevel,
            child: Text(
              'Próximo Nível',
              style: TextStyle(
                  fontFamily: 'WendyOne', fontSize: 18, color: Colors.white),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          SizedBox(height: 10),
          TextButton(
            onPressed: onExit,
            child: Text(
              'Sair',
              style: TextStyle(fontSize: 18, color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}