import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class PlayersData {
  static List players = [];
  final int id;
  final String? firstName;
  final String? lastName;
  final String? position;
  final String? height;
  final String? weight;
  final String? number;
  final String? country;
  final String? teamName;
  final String? teamFullName;
  final String? teamDivision;
  final String? teamConference;
  final String? teamAbv;

  PlayersData({
    required this.id,
    this.firstName,
    this.lastName,
    this.position,
    this.height,
    this.weight,
    this.number,
    this.country,
    this.teamName,
    this.teamFullName,
    this.teamDivision,
    this.teamConference,
    this.teamAbv,
  });

  static getPlayers() async {
    await PlayersData.fetchData();
    return PlayersData.players;
  }

  static fetchData() async {
    await dotenv.load(fileName: ".env");
    final Uri endpoint = Uri.parse('https://api.balldontlie.io/v1/players');
    final String key = dotenv.get('API_KEY');
    final response = await http.get(endpoint, headers: {'Authorization': key});
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final players = data['data'];
      for (var element in players) {
        final player = PlayersData(
          id: element['id'],
          firstName: element['first_name'],
          lastName: element['last_name'],
          position: element['position'],
          height: element['height'],
          weight: element['weight'],
          number: element['jersey_number'],
          country: element['country'],
          teamName: element['team']['name'],
          teamFullName: element['team']['full_name'],
          teamDivision: element['team']['division'],
          teamConference: element['team']['conference'],
          teamAbv: element['team']['ABV'],
        );
        PlayersData.players.add(player);
      }
    } else {
      return ('error : ${response.body}');
    }
  }
}
