import 'package:flutter/material.dart';
import 'package:xo_game/app_colors.dart';

class DividerWidget extends StatelessWidget {
  final double height;
  final double width;
  const DividerWidget({
    this.height = double.infinity,
    this.width = double.infinity,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
      ),
      child: Container(color: blackColor, height: height, width: width),
    );
  }
}
