import '../models/playersData.dart';

class PlayerViewModel {
  static Future<List<PlayersData>> playerByTeam(String teamAbv) async {
    final List<PlayersData> players = await PlayersData.getPlayers();

    final filtered = players
        .where((p) => p.teamAbv?.contains(teamAbv) ?? false)
        .toList();

    return filtered;
  }
}
