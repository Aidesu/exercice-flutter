import 'package:flutter/material.dart';

class MyAppBar extends StatelessWidget {
  final String title;
  final Color bgColor;
  final Color tColor;

  const MyAppBar({
    required this.title,
    required this.bgColor,
    required this.tColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: TextStyle(color: tColor)),
      iconTheme: IconThemeData(color: tColor),
      backgroundColor: bgColor,
      centerTitle: true,
    );
  }
}
