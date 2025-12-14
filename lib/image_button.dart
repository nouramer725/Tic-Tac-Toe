import 'package:flutter/material.dart';
import 'package:xo_game/app_colors.dart';

class ImageButton extends StatelessWidget {
  String symbol;
  VoidCallback? onPressed;
  ImageButton({required this.symbol, required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(whiteColor),
        padding: WidgetStateProperty.all(const EdgeInsets.all(30)),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
        ),
      ),
      onPressed: onPressed,
      child: Image.asset("assets/$symbol.png"),
    );
  }
}
