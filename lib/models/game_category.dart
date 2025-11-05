import 'package:flutter/material.dart';

enum GameCategory {
  flags('Flags', '🏳️', Colors.red),
  logos('Logos', '🎯', Colors.blue),
  food('Food', '🍕', Colors.orange),
  drinks('Drinks', '🥤', Colors.cyan),
  cities('Cities', '🏙️', Colors.green),
  songs('Songs', '🎵', Colors.purple),
  voices('Voices', '🎤', Colors.pink);

  final String name;
  final String emoji;
  final Color color;

  const GameCategory(this.name, this.emoji, this.color);
}

