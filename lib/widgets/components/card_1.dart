import 'package:flutter/material.dart';

final List<String> perso = [
  "kuromi",
  "myMelody",
  "helloKitty",
  "cinnamoroll",
  "keroppi",
  "pompompurin",
  "badtz-maru",
  "gudetama",
  "draco",
];

class Card1 extends StatelessWidget {
  final int img;
  final Color color;
  const Card1({required this.img, required this.color, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      color: color,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/${perso[img]}.png', width: 100),
          ],
        ),
      ),
    );
  }
}
