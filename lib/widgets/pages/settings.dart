import 'package:flutter/material.dart';
import '../components/card_1.dart';
import '../layouts/bottomBar.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Settings", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      drawer: Drawer(),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                children: [Expanded(child: Container(color: Colors.purple))],
              ),
            ),

            Expanded(
              flex: 5,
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
