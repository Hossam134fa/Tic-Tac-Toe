import 'package:flutter/material.dart';
import 'package:xo/xo_styles.dart';

class XoButton extends StatelessWidget {
  final String symbol;
  final Function onClick;
  final int index;
  const XoButton({super.key, this.symbol = "", required this.onClick ,required this.index});

  @override
  Widget build(BuildContext context) {
    Widget image;
    if (symbol == "X" || symbol == "O") {
      image = Image.asset(symbol == "X" ? XoAssets.icX : XoAssets.icO);
    } else {
      image = SizedBox(width: double.infinity,height: double.infinity,);
    }
    return Expanded(
      child: InkWell(
        onTap: () {
          onClick(index);
        },
        child: image,
      ),
    );
  }
}
