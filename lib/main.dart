import 'package:exercice_flutter/models/teamsData.dart';
import 'package:exercice_flutter/widgets/pages/players.dart';
import './models/playersData.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import './widgets/pages/home.dart';
import './widgets/pages/settings.dart';
import './widgets/pages/profile.dart';
import './widgets/pages/cards.dart';
import './widgets/pages/counterTeams.dart';
import './models/teamsData.dart';
import './widgets/pages/Teams.dart';
import './widgets/pages/player.dart';
import './widgets/pages/team.dart';

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => Home()),
    GoRoute(path: '/settings', builder: (context, state) => Settings()),
    GoRoute(path: '/profile', builder: (context, state) => Profile()),
    GoRoute(path: '/cards', builder: (context, state) => Cards()),
    GoRoute(path: '/counter', builder: (context, state) => CounterTeams()),
    GoRoute(path: '/players', builder: (context, state) => Players()),
    GoRoute(path: '/teams', builder: (context, state) => Teams()),
    GoRoute(
      path: '/player',
      builder: (context, state) {
        final player = state.extra as PlayersData;
        return Player(player: player);
      },
    ),
    GoRoute(
      path: '/team',
      builder: (context, state) {
        final team = state.extra as TeamsData;
        return Team(team: team);
      },
    ),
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
