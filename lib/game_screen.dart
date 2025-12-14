import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:xo_game/app_colors.dart';
import 'package:xo_game/item_build_widget.dart';
import 'divider.dart';
import 'game_board_args.dart';

class GameScreen extends StatefulWidget {
  static const String routeName = 'game_screen';
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  List<String> boardTitle = ["", "", "", "", "", "", "", "", ""];
  int player1Score = 0;
  int player2Score = 0;
  String title = "Player1's Turn";

  late StopWatchTimer stopWatchTimer;

  late GameBoardArgs args;

  @override
  void initState() {
    super.initState();
    stopWatchTimer = StopWatchTimer(mode: StopWatchMode.countUp);
    stopWatchTimer.onStartTimer();
  }

  @override
  void dispose() {
    stopWatchTimer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    args = ModalRoute.of(context)?.settings.arguments as GameBoardArgs;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [lightBlueColor, darkBlurColor],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: transColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              spacing: 20,
              children: [
                Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: StreamBuilder<int>(
                    stream: stopWatchTimer.rawTime,
                    initialData: 0,
                    builder: (context, snapshot) {
                      final displayTime = StopWatchTimer.getDisplayTime(
                        snapshot.data!,
                        hours: false,
                        milliSecond: false,
                      );

                      return Text(
                        displayTime,
                        style: GoogleFonts.inter(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    },
                  ),
                ),
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 36,
                    fontWeight: FontWeight.w600,
                    color: whiteColor,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Player 1(${args.player1Symbol})",
                          style: GoogleFonts.inter(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: whiteColor,
                          ),
                        ),
                        Text(
                          "Score: $player1Score ",
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: whiteColor,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Player 2(${args.player2Symbol})",
                          style: GoogleFonts.inter(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: whiteColor,
                          ),
                        ),
                        Text(
                          "Score: $player2Score",
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: whiteColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: whiteColor,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: ItemBuildWidget(
                                  symbol: boardTitle[0],
                                  onButtonTap: () {
                                    onButtonTapFunc(0);
                                  },
                                  index: 0,
                                ),
                              ),
                              DividerWidget(width: 2),
                              Expanded(
                                child: ItemBuildWidget(
                                  symbol: boardTitle[1],
                                  onButtonTap: () {
                                    onButtonTapFunc(1);
                                  },
                                  index: 1,
                                ),
                              ),
                              DividerWidget(width: 2),
                              Expanded(
                                child: ItemBuildWidget(
                                  symbol: boardTitle[2],
                                  onButtonTap: () {
                                    onButtonTapFunc(2);
                                  },
                                  index: 2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        DividerWidget(height: 2),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: ItemBuildWidget(
                                  symbol: boardTitle[3],
                                  onButtonTap: () {
                                    onButtonTapFunc(3);
                                  },
                                  index: 3,
                                ),
                              ),
                              DividerWidget(width: 2),
                              Expanded(
                                child: ItemBuildWidget(
                                  symbol: boardTitle[4],
                                  onButtonTap: () {
                                    onButtonTapFunc(4);
                                  },
                                  index: 4,
                                ),
                              ),
                              DividerWidget(width: 2),
                              Expanded(
                                child: ItemBuildWidget(
                                  onButtonTap: () {
                                    onButtonTapFunc(5);
                                  },
                                  index: 5,
                                  symbol: boardTitle[5],
                                ),
                              ),
                            ],
                          ),
                        ),
                        DividerWidget(height: 2),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: ItemBuildWidget(
                                  onButtonTap: () {
                                    onButtonTapFunc(6);
                                  },
                                  index: 6,
                                  symbol: boardTitle[6],
                                ),
                              ),
                              DividerWidget(width: 2),
                              Expanded(
                                child: ItemBuildWidget(
                                  onButtonTap: () {
                                    onButtonTapFunc(7);
                                  },
                                  index: 7,
                                  symbol: boardTitle[7],
                                ),
                              ),
                              DividerWidget(width: 2),
                              Expanded(
                                child: ItemBuildWidget(
                                  onButtonTap: () {
                                    onButtonTapFunc(8);
                                  },
                                  index: 8,
                                  symbol: boardTitle[8],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  int counter = 0;

  void onButtonTapFunc(int index) {
    if (boardTitle[index].isNotEmpty) {
      return;
    }
    if (counter % 2 == 0) {
      boardTitle[index] = args.player1Symbol;
      title = "Player2's Turn";
    } else {
      boardTitle[index] = args.player2Symbol;
      title = "Player1's Turn";
    }
    counter++;
    if (checkWinner("x")) {
      title = "Player1 Won";
      player1Score++;
      Future.delayed(Duration(seconds: 1), () => initBoard());
    } else if (checkWinner("o")) {
      title = "Player2 Won";
      player2Score++;
      Future.delayed(Duration(seconds: 1), () => initBoard());
    } else if (counter == 9) {
      title = "Draw";
      Future.delayed(Duration(seconds: 1), () => initBoard());
    }
    setState(() {});
  }

  bool checkWinner(String symbol) {
    for (int i = 0; i <= 6; i += 3) {
      if (boardTitle[i] == symbol &&
          boardTitle[i + 1] == symbol &&
          boardTitle[i + 2] == symbol) {
        return true;
      }
    }

    for (int i = 0; i < 3; i++) {
      if (boardTitle[i] == symbol &&
          boardTitle[i + 3] == symbol &&
          boardTitle[i + 6] == symbol) {
        return true;
      }
    }

    if (boardTitle[0] == symbol &&
        boardTitle[4] == symbol &&
        boardTitle[8] == symbol) {
      return true;
    }

    if (boardTitle[2] == symbol &&
        boardTitle[4] == symbol &&
        boardTitle[6] == symbol) {
      return true;
    }

    return false;
  }

  void initBoard() {
    boardTitle = ["", "", "", "", "", "", "", "", ""];
    counter = 0;
    title = "Player1's Turn";
    stopWatchTimer.onResetTimer();
    stopWatchTimer.onStartTimer();
    setState(() {});
  }
}
