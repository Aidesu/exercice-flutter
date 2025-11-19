import 'package:exercice_flutter/widgets/components/drawer.dart';
import 'package:exercice_flutter/widgets/layouts/bottomBar.dart';
import '../../models/teamsData.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Teams extends StatefulWidget {
  const Teams({super.key});

  @override
  State<Teams> createState() => _TeamsState();
}

class _TeamsState extends State<Teams> {
  Future<List<dynamic>> getData() async {
    final data = await TeamsData.getTeams();
    return data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("チーム", style: TextStyle(color: Colors.white)),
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

          final teams = snapshot.data ?? [];

          return Center(
            child: Container(
              color: Colors.black,
              child: ListView.builder(
                itemCount: teams.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => context.go('/team', extra: teams[index]),
                    child: Container(
                      margin: EdgeInsets.fromLTRB(10, 2, 10, 10),
                      padding: EdgeInsets.fromLTRB(10, 8, 10, 8),
                      decoration: BoxDecoration(
                        border: Border.all(width: 2, color: Colors.grey),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  teams[index].name ?? '',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  teams[index].city ?? '',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  teams[index].fullName ?? '',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      teams[index].division ?? '',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      teams[index].conference ?? '',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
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
          );
        },
      ),
      bottomNavigationBar: BottomBar(),
    );
  }
}


// FutureBuilder(
//         future: future,
//         builder: (context, snapshot) {
//           return Center();
//         },
//       ),