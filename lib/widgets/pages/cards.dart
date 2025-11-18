import 'package:exercice_flutter/widgets/components/card/card_text_column.dart';
import 'package:flutter/material.dart';
import '../components/drawer.dart';
import '../layouts/bottomBar.dart';
import '../../models/cards.dart';

class Cards extends StatelessWidget {
  final List cards = [
    {
      "id": "1",
      "name": "Kuromi",
      "universe": "Sanrio",
      "rarity": "Epic",
      "points_gain": 7,
      "passive": "If she scores first, +2 extra points.",
      "image": "kuromi",
      "role": "Leader",
    },
    {
      "id": "3",
      "name": "Hello Kitty",
      "universe": "Sanrio",
      "rarity": "Common",
      "points_gain": 3,
      "passive": "Allied cards gain +1 point this turn.",
      "image": "helloKitty",
      "role": "Co-lead",
    },
    {
      "id": "2",
      "name": "Cinnamoroll",
      "universe": "Sanrio",
      "rarity": "Rare",
      "points_gain": 5,
      "passive": "Reduce an enemy card's points by 1 this turn.",
      "image": "cinnamoroll",
      "role": "Leader",
    },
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
            itemCount: 3,

            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.fromLTRB(5, 0, 5, 45),
                padding: EdgeInsets.all(6),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(255, 247, 28, 255),
                      Color.fromARGB(255, 220, 132, 122),
                      Color.fromARGB(255, 247, 184, 255),
                      Color.fromARGB(255, 247, 28, 255),
                      Color.fromARGB(255, 133, 29, 203),
                    ],
                    begin: AlignmentGeometry.topLeft,
                    end: AlignmentGeometry.bottomRight,
                  ),
                ),
                height: 700,
                child: Center(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 650,
                        padding: EdgeInsets.fromLTRB(25, 10, 25, 0),

                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          gradient: LinearGradient(
                            colors: [
                              const Color.fromARGB(255, 63, 9, 107),
                              const Color.fromARGB(255, 103, 24, 167),
                              const Color.fromARGB(255, 100, 51, 141),
                            ],
                            begin: Alignment.topRight,
                            end: Alignment.bottomLeft,
                          ),
                        ),

                        child: Column(
                          children: [
                            Expanded(
                              child: Text(
                                cards[index]['name'],
                                style: TextStyle(
                                  fontSize: 50,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Image.asset(
                                'assets/images/${cards[index]['image']}.png',
                              ),
                            ),
                            Divider(
                              height: 50,
                              color: const Color.fromARGB(255, 17, 1, 46),
                            ),
                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: CardTextColumn(
                                      text_1: cards[index]['rarity'],
                                      text_2: cards[index]['universe'],
                                      label_1: 'Rarity',
                                      label_2: 'Universe',
                                    ),
                                  ),
                                  Expanded(
                                    child: CardTextColumn(
                                      text_1: cards[index]['points_gain']
                                          .toString(),
                                      text_2: cards[index]['role'],
                                      label_1: 'Points',
                                      label_2: 'Role',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: BottomBar(),
    );
  }
}
