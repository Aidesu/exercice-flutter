import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class TeamsData {
  static List teams = [];
  final int id;
  final String? division;
  final String? conference;
  final String? city;
  final String? name;
  final String? fullName;
  final String? abv;

  TeamsData({
    required this.id,
    this.division,
    this.conference,
    this.city,
    this.name,
    this.fullName,
    this.abv,
  });

  static getTeams() async {
    await TeamsData.fetchAll();
    return TeamsData.teams;
  }

  static fetchAll() async {
    await dotenv.load(fileName: ".env");
    final Uri endpoint = Uri.parse('https://api.balldontlie.io/v1/teams');
    final String key = dotenv.get('API_KEY');
    final response = await http.get(
      endpoint,
      headers: ({'Authorization': key}),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print(jsonDecode(response.body));

      final teamsData = data['data'];
      for (var element in teamsData) {
        final team = TeamsData(
          id: element['id'],
          division: element['division'],
          conference: element['conference'],
          city: element['city'],
          name: element['name'],
          fullName: element['full_name'],
          abv: element['abbreviation'],
        );
        TeamsData.teams.add(team);
      }
    } else {
      return ('error : ${response.body}');
    }
  }
}
