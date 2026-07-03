import 'package:flutter/material.dart';

class League {
  final String name;
  final String abbreviation;
  final Color color;
  final IconData icon;

  const League({
    required this.name,
    required this.abbreviation,
    required this.color,
    required this.icon,
  });
}
