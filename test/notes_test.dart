import 'package:flutter_test/flutter_test.dart';
import 'package:notes_app/models/note.dart';
import 'package:notes_app/providers/notes_provider.dart';

void main() {
  test('save, edit, search and delete', () {
    final p = NotesProvider();
    expect(p.save(title: ' ', body: '', color: noteColors[0]), false);
    p.save(title: 'Shopping', body: 'milk, bread', color: noteColors[0]);
    p.save(title: 'Study', body: 'Flutter provider', color: noteColors[1]);
    p.setSearch('BREAD');
    expect(p.notes.single.title, 'Shopping');
    p.setSearch('');
    final id = p.notes.last.id;
    p.save(id: id, title: 'Shopping list', body: 'milk', color: noteColors[2]);
    expect(p.notes.first.title, 'Shopping list');
    p.delete(id);
    expect(p.count, 1);
  });
}
