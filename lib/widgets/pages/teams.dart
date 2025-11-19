import 'package:exercice_flutter/widgets/components/drawer.dart';
import 'package:exercice_flutter/widgets/layouts/bottomBar.dart';
import 'package:flutter/material.dart';

class Teams extends StatelessWidget {
  const Teams({super.key});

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
      body: Center(child: Column(children: [Text("Teams")])),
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