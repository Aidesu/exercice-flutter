import 'package:exercice_flutter/models/playersData.dart';
import 'package:exercice_flutter/widgets/components/drawer.dart';
import 'package:exercice_flutter/widgets/layouts/bottomBar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Players extends StatefulWidget {
  Players({super.key});

  @override
  State<Players> createState() => _PlayersState();
}

class _PlayersState extends State<Players> {
  Future<List<dynamic>> getData() async {
    final data = await PlayersData.getPlayers();
    return data;
  }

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
      body: FutureBuilder(
        future: getData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator();
          }
          if (snapshot.hasError) {
            return Text('Error : ${snapshot.error}');
          }

          final players = snapshot.data ?? [];

          return Center(
            child: ListView.builder(
              itemCount: players.length,
              itemBuilder: (context, index) {
                if (players[index].firstName == null) {
                  return Container(
                    height: 5,
                    width: double.infinity,
                    color: Colors.green,
                  );
                } else {
                  return Container(
                    color: Colors.black,

                    width: double.infinity,
                    child: Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Column(
                            children: [
                              Icon(
                                Icons.person,
                                color: Colors.white,
                                size: 250,
                              ),
                              Row(
                                children: [
                                  Text(
                                    players[index].firstName ?? 'no',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    players[index].lastName ?? 'no',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    players[index].number ?? 'no',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    'Height : ${players[index].height}',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  VerticalDivider(width: 25),
                                  Text(
                                    'Weight : ${players[index].weight}',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ],
                              ),
                              Text(
                                players[index].country ?? 'no',
                                style: TextStyle(color: Colors.white),
                              ),
                              Text(
                                players[index].teamFullName ?? 'no',
                                style: TextStyle(color: Colors.white),
                              ),
                              Row(
                                children: [
                                  Text(
                                    players[index].teamDivision ?? 'no',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    players[index].teamConference ?? 'no',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }
              },
            ),
          );
        },
      ),
      bottomNavigationBar: BottomBar(),
    );
  }
}
