import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import './widgets/pages/home.dart';
import './widgets/pages/settings.dart';
import './widgets/pages/profile.dart';

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => Home()),
    GoRoute(path: '/settings', builder: (context, state) => Settings()),
    GoRoute(path: '/profile', builder: (context, state) => Profile()),
  ],
);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
      title: 'My app',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
    );
  }
}
