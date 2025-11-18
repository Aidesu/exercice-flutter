import 'dart:convert';
import 'package:flutter/services.dart';

class Cards {
  final int id;
  final String name;
  final String universe;
  final String rarity;
  final int points_gain;
  final String passive;

  static List cards = [];

  Cards(
    this.id,
    this.name,
    this.universe,
    this.rarity,
    this.points_gain,
    this.passive,
  );

  static fetchAll() async {
    final response = await rootBundle.loadString(
      '../../assets/data/cards.json',
    );
    final data = jsonDecode(response);
    for (var d in data) {
      final card = Cards(
        d['id'],
        d['name'],
        d['universe'],
        d['rarity'],
        d['points_gain'],
        d['passive'],
      );
      Cards.cards.add(card);
    }
  }
}
