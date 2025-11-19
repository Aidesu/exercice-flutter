import 'package:exercice_flutter/widgets/components/drawer.dart';
import 'package:exercice_flutter/widgets/layouts/bottomBar.dart';
import '../../models/playersData.dart';
import 'package:flutter/material.dart';

class Player extends StatelessWidget {
  final PlayersData player;
  const Player({required this.player, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${player.firstName} ${player.lastName}',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      drawer: MyDrawer(),
      body: Center(
        child: Container(
          color: Colors.black,
          padding: EdgeInsets.fromLTRB(35, 10, 35, 10),
          child: Column(
            children: [
              Icon(Icons.person, size: 200, color: Colors.white),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              player.firstName ?? '',
                              style: TextStyle(color: Colors.white),
                            ),
                            SizedBox(width: 6),
                            Text(
                              player.lastName ?? '',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Text(
                              'Height :',
                              style: TextStyle(color: Colors.white),
                            ),
                            SizedBox(width: 6),
                            Text(
                              '${player.height}"' ?? '',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Text(
                              'Weight :',
                              style: TextStyle(color: Colors.white),
                            ),
                            SizedBox(width: 6),
                            Text(
                              '${player.weight} lbs' ?? '',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Text(
                              player.teamFullName ?? '',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Text(
                              player.teamDivision ?? '',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              player.country ?? '',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              'Number :',
                              style: TextStyle(color: Colors.white),
                            ),
                            SizedBox(width: 6),
                            Text(
                              player.number ?? '',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              'Position :',
                              style: TextStyle(color: Colors.white),
                            ),
                            SizedBox(width: 6),
                            Text(
                              player.position ?? '',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              player.teamName ?? '',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              player.teamConference ?? '',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomBar(),
    );
  }
}
