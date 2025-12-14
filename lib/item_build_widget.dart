import 'package:flutter/material.dart';

typedef VoidCallback = void Function();

class ItemBuildWidget extends StatelessWidget {
  String symbol;
  int index;
  VoidCallback? onButtonTap;
  ItemBuildWidget({
    required this.index,
    required this.onButtonTap,
    required this.symbol,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: InkWell(
        onTap: onButtonTap,
        child: symbol.isEmpty ? Container() : Image.asset("assets/$symbol.png"),
      ),
    );
  }
}
