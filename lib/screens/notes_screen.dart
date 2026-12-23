import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:notes_app/providers/notes_provider.dart';
import 'package:notes_app/screens/edit_note_screen.dart';
import 'package:notes_app/widgets/note_card.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pro = context.watch<NotesProvider>();
    final list = pro.notes;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: Text('Notes (${pro.count})'), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
            child: TextField(
              onChanged: pro.setSearch,
              decoration: InputDecoration(
                hintText: 'Search notes',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? Center(
                    child: Text(pro.count == 0 ? 'No notes yet, press + to add one' : 'Nothing matches your search',
                        style: const TextStyle(color: Colors.grey)),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: width > 700 ? 4 : 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                    ),
                    itemCount: list.length,
                    itemBuilder: (_, i) => NoteCard(
                      note: list[i],
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EditNoteScreen(note: list[i]))),
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add note',
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EditNoteScreen())),
        child: const Icon(Icons.add),
      ),
    );
  }
}
