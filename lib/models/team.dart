import 'package:flutter/material.dart';

class Team {
  final String name;
  final String shortName;
  final String abbreviation;
  final Color color;

  const Team({
    required this.name,
    required this.shortName,
    required this.abbreviation,
    required this.color,
  });
}
