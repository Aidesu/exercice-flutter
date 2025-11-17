import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Colors.black,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home, size: 35), label: "ホーム"),

        BottomNavigationBarItem(
          icon: Icon(Icons.inventory, size: 35),
          label: "インベントル",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.view_carousel_rounded, size: 35),
          label: "カード",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings, size: 35),
          label: "設定",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_circle, size: 35),
          label: "アカウント",
        ),
      ],
    );
  }
}
