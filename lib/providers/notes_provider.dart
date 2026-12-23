import 'package:flutter/material.dart';
import 'package:notes_app/models/note.dart';

class NotesProvider extends ChangeNotifier {
  final List<Note> _notes = [];
  String search = '';
  int _nextId = 1;

  // newest first, and only what matches the search
  List<Note> get notes {
    final s = search.trim().toLowerCase();
    final list = _notes.where((n) => s.isEmpty || n.title.toLowerCase().contains(s) || n.body.toLowerCase().contains(s)).toList();
    list.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return list;
  }

  int get count => _notes.length;

  bool save({int? id, required String title, required String body, required Color color}) {
    if (title.trim().isEmpty && body.trim().isEmpty) return false;

    if (id == null) {
      _notes.add(Note(id: _nextId++, title: title.trim(), body: body.trim(), color: color));
    } else {
      final n = _notes.firstWhere((n) => n.id == id);
      n.title = title.trim();
      n.body = body.trim();
      n.color = color;
      n.updatedAt = DateTime.now();
    }
    notifyListeners();
    return true;
  }

  void delete(int id) {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
  }

  void setSearch(String s) {
    search = s;
    notifyListeners();
  }
}
