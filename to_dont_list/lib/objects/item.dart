// Data class to keep the string and have an abbreviation function

import 'package:flutter/material.dart';

class Item {
  const Item(
      {required this.name,
      required this.hero,
      required this.color,
      required this.issueNumber});

  final String name;
  final String hero;
  final int issueNumber;
  final Color color;

  String abbrev() {
    return name.substring(0, 1);
  }
}
