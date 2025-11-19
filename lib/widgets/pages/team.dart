import 'package:exercice_flutter/widgets/components/drawer.dart';
import 'package:exercice_flutter/widgets/layouts/bottomBar.dart';
import '../../view_model/playerViewModel.dart';
import 'package:flutter/material.dart';
import '../../models/teamsData.dart';

class Team extends StatefulWidget {
  final TeamsData team;
  const Team({required this.team, super.key});

  @override
  State<Team> createState() => _TeamState();
}

class _TeamState extends State<Team> {
  List playersTeam = [];

  Future<void> getFiltredPlayer() async {
    final getPlayer = await PlayerViewModel.playerByTeam(widget.team.abv ?? '');
    setState(() {
      playersTeam = getPlayer;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.team.fullName ?? 'Undefined',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      bottomNavigationBar: BottomBar(),
      drawer: MyDrawer(),
      body: Center(
        child: Container(
          padding: EdgeInsets.fromLTRB(25, 10, 25, 10),
          color: Colors.black,
          width: double.infinity,
          child: Column(
            children: [
              Icon(Icons.sports_basketball, size: 200, color: Colors.white),
              Row(
                children: [
                  Text(
                    widget.team.fullName ?? '',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    widget.team.division ?? '',
                    style: TextStyle(color: Colors.white),
                  ),
                  SizedBox(width: 6),
                  Text(
                    widget.team.conference ?? '',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    widget.team.city ?? '',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
              Divider(thickness: 1),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'プレイアー',
                    style: TextStyle(color: Colors.white, fontSize: 35),
                  ),
                  ListView.builder(
                    itemCount: playersTeam.length,
                    itemBuilder: (context, index) {
                      return Container(
                        color: Colors.grey,
                        child: Row(
                          children: [Text(playersTeam[index].firstName)],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
