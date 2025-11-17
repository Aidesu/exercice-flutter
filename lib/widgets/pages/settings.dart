import 'package:flutter/material.dart';
import '../components/drawer.dart';
import '../components/card_1.dart';
import '../layouts/bottomBar.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("カードカテゴリ", style: TextStyle(color: Colors.white)),
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      drawer: MyDrawer(),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      color: Colors.purple,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "す",
                            style: TextStyle(
                              fontSize: 55,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "べ",
                            style: TextStyle(
                              fontSize: 55,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "て",
                            style: TextStyle(
                              fontSize: 55,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 35),
                          Text(
                            "ー",
                            style: TextStyle(
                              fontSize: 55,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 35),
                          Text(
                            "全",
                            style: TextStyle(
                              fontSize: 55,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "て",
                            style: TextStyle(
                              fontSize: 55,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 7,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 6),
                      Card1(img: 0, color: Colors.deepPurple),
                      SizedBox(width: 6),
                      Card1(img: 1, color: Colors.pinkAccent),
                      SizedBox(width: 6),
                      Card1(img: 2, color: Colors.white),
                    ],
                  ),
                  SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 6),
                      Card1(img: 3, color: Colors.lightBlueAccent),
                      SizedBox(width: 6),
                      Card1(img: 4, color: Colors.lightGreen),
                      SizedBox(width: 6),
                      Card1(img: 5, color: Colors.orangeAccent),
                    ],
                  ),
                  SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 6),
                      Card1(img: 6, color: Colors.white70),
                      SizedBox(width: 6),
                      Card1(img: 7, color: Colors.deepOrangeAccent),
                      SizedBox(width: 6),
                      Card1(img: 8, color: Colors.blueGrey),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomBar(),
    );
  }
}
