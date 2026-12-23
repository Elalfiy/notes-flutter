import 'package:flutter/material.dart';

class Note {
  final int id;
  String title;
  String body;
  Color color;
  DateTime updatedAt;

  Note({required this.id, required this.title, required this.body, required this.color, DateTime? updatedAt})
      : updatedAt = updatedAt ?? DateTime.now();
}

const noteColors = [
  Color(0xFFFFF59D),
  Color(0xFFFFCC80),
  Color(0xFFA5D6A7),
  Color(0xFF90CAF9),
  Color(0xFFF48FB1),
  Color(0xFFE0E0E0),
];
