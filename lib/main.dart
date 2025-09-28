import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const MyChessApp());
}

class MyChessApp extends StatelessWidget {
  const MyChessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chess App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ChessHomePage(),
    );
  }
}

class ChessHomePage extends StatelessWidget {
  const ChessHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    String board = 'assets/chess/chess_board.jpg';

    return Scaffold(
      appBar: AppBar(title: const Text('Chess Home Page')),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(8.0),
            margin: EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(board, height: 350, width: 350),
          ),
          Container(
            padding: EdgeInsets.all(8.0),
            margin: EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.green, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset('assets/chess/ChessPiecesArray.png'),
          ),
        ],
      ),
    );
  }
}
