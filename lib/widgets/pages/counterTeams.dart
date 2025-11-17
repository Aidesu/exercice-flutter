import 'package:flutter/material.dart';
import '../components/drawer.dart';
import '../layouts/bottomBar.dart';

class CounterTeams extends StatefulWidget {
  CounterTeams({super.key});

  @override
  State<CounterTeams> createState() => _CounterTeamsState();
}

class _CounterTeamsState extends State<CounterTeams> {
  int scoreA = 0;
  int scoreB = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ホーム", style: TextStyle(color: Colors.black)),
        iconTheme: IconThemeData(color: Colors.black),
        backgroundColor: Colors.orangeAccent,
        centerTitle: true,
      ),
      drawer: MyDrawer(),
      body: Center(
        child: Column(
          children: [
            Expanded(
              flex: 9,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          "Team A",
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Divider(thickness: 2),
                        Expanded(
                          child: Center(
                            child: Text(
                              scoreA.toString(),

                              style: TextStyle(
                                fontSize: scoreA < 100 ? 150 : 100,
                              ),
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              scoreA++;
                            });
                          },
                          child: Text("add 1 point"),
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.orange,
                            fixedSize: Size(125, 25),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              scoreA += 2;
                            });
                          },
                          child: Text("add 2 point"),
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.orange,
                            fixedSize: Size(125, 25),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              scoreA += 3;
                            });
                          },
                          child: Text("add 3 point"),
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.orange,
                            fixedSize: Size(125, 25),
                          ),
                        ),
                      ],
                    ),
                  ),
                  VerticalDivider(thickness: 2),

                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          "Team B",
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Divider(thickness: 2),
                        Expanded(
                          child: Center(
                            child: Text(
                              scoreB.toString(),
                              style: TextStyle(
                                fontSize: scoreB < 100 ? 150 : 100,
                              ),
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              scoreB++;
                            });
                          },
                          child: Text("add 1 point"),
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.orange,
                            fixedSize: Size(125, 25),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              scoreB += 2;
                            });
                          },
                          child: Text("add 2 point"),
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.orange,
                            fixedSize: Size(125, 25),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              scoreB += 3;
                            });
                          },
                          child: Text("add 3 point"),
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.orange,
                            fixedSize: Size(125, 25),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 50),
            Expanded(
              flex: 1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        scoreA = 0;
                        scoreB = 0;
                      });
                    },
                    child: Text("Reset"),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.orange,
                      fixedSize: Size(125, 25),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
          ],
        ),
      ),
      bottomNavigationBar: BottomBar(),
    );
  }
}
