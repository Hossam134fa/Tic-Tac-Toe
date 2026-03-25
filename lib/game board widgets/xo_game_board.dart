import 'dart:async';
import 'package:flutter/material.dart';
import 'package:xo/game%20board%20widgets/xo_button.dart';
import 'package:xo/xo_styles.dart';

class XoGameBoard extends StatefulWidget {
  static const routeName = "XoGameBoard";
  const XoGameBoard({super.key});

  @override
  State<XoGameBoard> createState() => _XoGameBoardState();
}

class _XoGameBoardState extends State<XoGameBoard> {
  late Timer timer;
  int counter = 0;
  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {});
    });
  }

  List<String> board = ["", "", "", "", "", "", "", "", ""];
  String firstPlayer = "";
  String secondPlayer = "";

  @override
  Widget build(BuildContext context) {
    firstPlayer = ModalRoute.of(context)!.settings.arguments as String;
    secondPlayer = firstPlayer == "O" ? "X" : "O";
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff00D2FF), Color(0xff3A7BD5)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 24,
            children: [
              buildTimer(),
              SizedBox(height: 32),
              buildPlayerTurn(),
              SizedBox(height: 24),
              buildBoard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTimer() {
    int seconds = timer.tick;
    int minutes = seconds ~/ 60;
    seconds %= 60;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(44),
      ),
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.symmetric(vertical: 18),
      child: Text(
        "${minutes >= 10 ? minutes : "0$minutes"}:${seconds >= 10 ? seconds : "0$seconds"}",
        textAlign: TextAlign.center,
        style: XoTextStyles.black32SemiBold,
      ),
    );
  }

  Widget buildPlayerTurn() => Text(
    "Player ${counter % 2 == 0 ? 1 : 2}'s Turn",
    style: XoTextStyles.white36Bold,
    textAlign: TextAlign.center,
  );

  Widget buildBoard() => Expanded(
    child: Container(
      margin: EdgeInsets.only(left: 16, right: 16, bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(44),
      ),
      child: Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              VerticalDivider(
                color: Colors.black,
                thickness: 1,
                endIndent: 22,
                indent: 22,
              ),
              VerticalDivider(
                color: Colors.black,
                thickness: 1,
                endIndent: 22,
                indent: 22,
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Divider(
                color: Colors.black,
                thickness: 1,
                endIndent: 22,
                indent: 22,
              ),
              Divider(
                color: Colors.black,
                thickness: 1,
                endIndent: 22,
                indent: 22,
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Row(
                  children: [
                    XoButton(
                      symbol: board[0],
                      onClick: onPlayerClick,
                      index: 0,
                    ),
                    XoButton(
                      symbol: board[1],
                      onClick: onPlayerClick,
                      index: 1,
                    ),
                    XoButton(
                      symbol: board[2],
                      onClick: onPlayerClick,
                      index: 2,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    XoButton(
                      symbol: board[3],
                      onClick: onPlayerClick,
                      index: 3,
                    ),
                    XoButton(
                      symbol: board[4],
                      onClick: onPlayerClick,
                      index: 4,
                    ),
                    XoButton(
                      symbol: board[5],
                      onClick: onPlayerClick,
                      index: 5,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    XoButton(
                      symbol: board[6],
                      onClick: onPlayerClick,
                      index: 6,
                    ),
                    XoButton(
                      symbol: board[7],
                      onClick: onPlayerClick,
                      index: 7,
                    ),
                    XoButton(
                      symbol: board[8],
                      onClick: onPlayerClick,
                      index: 8,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );

  void onPlayerClick(int index) {
    String symbol = counter % 2 == 0 ? firstPlayer : secondPlayer;
    if (board[index].isNotEmpty) return;
    board[index] = symbol;
    if (checkWinner()) {
      timer.cancel();
      showWinnerDiagonal("Player ${counter % 2 == 0 ? 1 : 2} is the winner.");
      resetTheBoard();
      return;
    }
    if (counter == 8) {
      timer.cancel();
      showWinnerDiagonal("Draw!!!!!!!!!!");
      counter = 0;
      resetTheBoard();
      return;
    }
    counter++;
    setState(() {});
  }

  void showWinnerDiagonal(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Want to restart the game?"),
            ),
          ],
        );
      },
    );
  }

  void resetTheBoard() {
    board = ["", "", "", "", "", "", "", "", ""];
    //setState(() {});
    counter = 0;
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {});
    });
  }

  bool checkWinner() {
    String symbol = counter % 2 == 0 ? "X" : "O";

    //Row
    if (board[0] == symbol && board[1] == symbol && board[2] == symbol) {
      return true;
    }
    if (board[3] == symbol && board[4] == symbol && board[5] == symbol) {
      return true;
    }
    if (board[6] == symbol && board[7] == symbol && board[8] == symbol) {
      return true;
    }

    ///Columns
    if (board[0] == symbol && board[3] == symbol && board[6] == symbol) {
      return true;
    }
    if (board[1] == symbol && board[4] == symbol && board[7] == symbol) {
      return true;
    }
    if (board[2] == symbol && board[5] == symbol && board[8] == symbol) {
      return true;
    }

    ///Diagonals
    if (board[0] == symbol && board[4] == symbol && board[8] == symbol) {
      return true;
    }
    if (board[2] == symbol && board[4] == symbol && board[6] == symbol) {
      return true;
    }
    return false;
  }
}
