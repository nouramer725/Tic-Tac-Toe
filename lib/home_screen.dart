import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:xo_game/app_colors.dart';
import 'package:xo_game/game_board_args.dart';
import 'package:xo_game/image_button.dart';
import 'game_screen.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = 'home_screen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/background.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: transColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 30
            ),
            child: Column(
              spacing: 15,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Pick who goes first?",
                  style: GoogleFonts.inter(
                    color: whiteColor,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ImageButton(
                      symbol: "x",
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          GameScreen.routeName,
                          arguments: GameBoardArgs(
                            player1Symbol: "x",
                            player2Symbol: "o",
                          ),
                        );
                      },
                    ),

                    ImageButton(
                      symbol: "o",
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          GameScreen.routeName,
                          arguments: GameBoardArgs(
                            player1Symbol: "o",
                            player2Symbol: "x",
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
