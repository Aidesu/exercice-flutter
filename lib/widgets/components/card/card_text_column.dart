import 'package:flutter/material.dart';

class CardTextColumn extends StatelessWidget {
  final String text_1;
  final String text_2;
  final String label_1;
  final String label_2;

  const CardTextColumn({
    this.text_1 = "text",
    this.text_2 = "text",
    this.label_1 = "text",
    this.label_2 = "text",
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: const Color.fromARGB(133, 0, 0, 0),
                borderRadius: BorderRadius.circular(25),
              ),
              padding: EdgeInsets.fromLTRB(16, 6, 16, 6),
              child: Text(
                '$label_1 : $text_1',
                style: TextStyle(color: Colors.white, fontSize: 17),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: const Color.fromARGB(133, 0, 0, 0),
                borderRadius: BorderRadius.circular(25),
              ),
              padding: EdgeInsets.fromLTRB(16, 6, 16, 6),
              child: Text(
                '$label_2 : $text_2',
                style: TextStyle(color: Colors.white, fontSize: 17),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
