import 'package:flutter/material.dart';
import 'package:xo/pick_player_screen.dart';
import 'package:xo/game%20board%20widgets/xo_game_board.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: PickPlayerScreen.routeName,
      routes: {
        PickPlayerScreen.routeName:(_) => PickPlayerScreen(),
        XoGameBoard.routeName:(_)=> XoGameBoard()
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
