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
        BottomNavigationBarItem(
          icon: IconButton(
            onPressed: () => context.go('/'),
            icon: Icon(Icons.home_filled, size: 35),
          ),
          label: 'ホーム',
        ),

        BottomNavigationBarItem(
          icon: IconButton(
            onPressed: () => context.go('/teams'),
            icon: Icon(Icons.sports_basketball, size: 35),
          ),
          label: "チーム",
        ),
        BottomNavigationBarItem(
          icon: IconButton(
            onPressed: () => context.go('/counter'),
            icon: Icon(Icons.scoreboard_outlined, size: 35),
          ),
          label: 'カウンター',
        ),
        BottomNavigationBarItem(
          icon: IconButton(
            onPressed: () => context.go('/players'),
            icon: Icon(Icons.people, size: 35),
          ),
          label: "プレイアー",
        ),
        BottomNavigationBarItem(
          icon: IconButton(
            onPressed: () => context.go('/cards'),
            icon: Icon(Icons.view_carousel, size: 35),
          ),
          label: "カード",
        ),
      ],
    );
  }
}
