import 'package:exercice_flutter/models/playersData.dart';
import 'package:exercice_flutter/widgets/components/drawer.dart';
import 'package:exercice_flutter/widgets/layouts/bottomBar.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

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
        title: Text("プレイアー", style: TextStyle(color: Colors.white)),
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
            child: Container(
              color: Colors.black,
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
                    return GestureDetector(
                      onTap: () => context.go('/player', extra: players[index]),
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 37, 37, 37),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        margin: EdgeInsets.fromLTRB(10, 4, 10, 10),
                        padding: EdgeInsets.fromLTRB(5, 6, 5, 6),
                        width: double.infinity,
                        child: Expanded(
                          flex: 2,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.person,
                                      color: Colors.white,
                                      size: 45,
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 3,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          players[index].firstName ?? '',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(width: 6),
                                        Text(
                                          players[index].lastName ?? '',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      players[index].teamName,
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      'Height : ${players[index].height}"',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 3,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Number : ${players[index].number}',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    SizedBox(height: 5),
                                    Row(
                                      children: [
                                        Text(
                                          players[index].teamDivision,
                                          style: TextStyle(color: Colors.white),
                                        ),
                                        SizedBox(width: 6),
                                        Text(
                                          players[index].teamConference,
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      'Weight : ${players[index].weight} lbs',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }
                },
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BottomBar(),
    );
  }
}


// Column(
//                               children: [
//                                 Icon(
//                                   Icons.person,
//                                   color: Colors.white,
//                                   size: 250,
//                                 ),
//                                 Row(
//                                   children: [
//                                     Text(
//                                       players[index].firstName ?? 'no',
//                                       style: TextStyle(color: Colors.white),
//                                     ),
//                                     SizedBox(width: 5),
//                                     Text(
//                                       players[index].lastName ?? 'no',
//                                       style: TextStyle(color: Colors.white),
//                                     ),
//                                     SizedBox(width: 5),
//                                     Text(
//                                       players[index].number ?? 'no',
//                                       style: TextStyle(color: Colors.white),
//                                     ),
//                                   ],
//                                 ),
//                                 Row(
//                                   children: [
//                                     Text(
//                                       'Height : ${players[index].height}',
//                                       style: TextStyle(color: Colors.white),
//                                     ),
//                                     VerticalDivider(width: 25),
//                                     Text(
//                                       'Weight : ${players[index].weight}',
//                                       style: TextStyle(color: Colors.white),
//                                     ),
//                                   ],
//                                 ),
//                                 Text(
//                                   players[index].country ?? 'no',
//                                   style: TextStyle(color: Colors.white),
//                                 ),
//                                 Text(
//                                   players[index].teamFullName ?? 'no',
//                                   style: TextStyle(color: Colors.white),
//                                 ),
//                                 Row(
//                                   children: [
//                                     Text(
//                                       players[index].teamDivision ?? 'no',
//                                       style: TextStyle(color: Colors.white),
//                                     ),
//                                     SizedBox(width: 5),
//                                     Text(
//                                       players[index].teamConference ?? 'no',
//                                       style: TextStyle(color: Colors.white),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),