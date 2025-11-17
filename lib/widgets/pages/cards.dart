import 'package:flutter/material.dart';
import '../components/drawer.dart';
import '../layouts/bottomBar.dart';

class Cards extends StatelessWidget {
  final List cards = [
    {"name": "Kuromi", "category": "Sanrio", "CP": 255},
    {"name": "Draco", "category": "Pokemon", "CP": 512},
    {"name": "Hello Kitty", "category": "Sanrio", "CP": 128},
    {"name": "My Melody", "category": "Sanrio", "CP": 255},
  ];
  Cards({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ホーム", style: TextStyle(color: Colors.white)),
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      drawer: MyDrawer(),
      body: Center(
        child: Container(
          color: Colors.black,
          child: ListView.builder(
            itemCount: 4,
            itemBuilder: (context, index) {
              return Text(
                cards[index]['name'],
                style: TextStyle(color: Colors.white),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: BottomBar(),
    );
  }
}
