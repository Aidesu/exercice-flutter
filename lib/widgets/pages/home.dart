import 'package:flutter/material.dart';
import '../components/drawer.dart';
import '../layouts/bottomBar.dart';

class Home extends StatelessWidget {
  final double cash = 0.000041385;
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("MyApp", style: TextStyle(color: Colors.white)),
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      drawer: MyDrawer(),
      body: Container(
        color: Colors.black,
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      color: Colors.redAccent,
                      height: 200,
                      margin: EdgeInsets.all(3),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.favorite, size: 100),
                          SizedBox(width: 25),
                          Icon(Icons.favorite, size: 100),
                          SizedBox(width: 25),
                          Icon(Icons.favorite, size: 100),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      color: const Color.fromARGB(255, 117, 33, 243),
                      height: 200,
                      margin: EdgeInsets.all(3),
                      child: Icon(Icons.currency_bitcoin, size: 100),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      color: const Color.fromARGB(255, 220, 207, 20),
                      height: 200,
                      margin: EdgeInsets.all(3),
                      child: Icon(Icons.currency_yen, size: 100),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      color: const Color.fromARGB(255, 220, 73, 188),
                      height: 200,
                      margin: EdgeInsets.all(3),
                      child: Icon(Icons.currency_rupee, size: 100),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(
                      color: const Color.fromARGB(255, 31, 124, 26),
                      height: 200,
                      margin: EdgeInsets.all(3),
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${cash} ',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("btc", style: TextStyle(fontSize: 20)),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      color: const Color.fromARGB(255, 178, 42, 42),
                      height: 200,
                      margin: EdgeInsets.all(3),
                      child: Icon(Icons.currency_exchange, size: 100),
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
