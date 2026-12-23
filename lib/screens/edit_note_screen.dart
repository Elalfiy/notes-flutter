import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:notes_app/models/note.dart';
import 'package:notes_app/providers/notes_provider.dart';

class EditNoteScreen extends StatefulWidget {
  final Note? note;
  const EditNoteScreen({super.key, this.note});

  @override
  State<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
  late final titleCon = TextEditingController(text: widget.note?.title ?? '');
  late final bodyCon = TextEditingController(text: widget.note?.body ?? '');
  late Color color = widget.note?.color ?? noteColors[0];

  void save() {
    final ok = context.read<NotesProvider>().save(
          id: widget.note?.id,
          title: titleCon.text,
          body: bodyCon.text,
          color: color,
        );
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('The note is empty')));
      return;
    }
    Navigator.pop(context);
  }

  Future<void> delete() async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete this note?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
        ],
      ),
    );
    if (yes == true && mounted) {
      context.read<NotesProvider>().delete(widget.note!.id);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: color,
      appBar: AppBar(
        backgroundColor: color,
        title: Text(widget.note == null ? 'New note' : 'Edit note'),
        actions: [
          if (widget.note != null) IconButton(tooltip: 'Delete', icon: const Icon(Icons.delete_outline), onPressed: delete),
          IconButton(tooltip: 'Save', icon: const Icon(Icons.check), onPressed: save),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (final c in noteColors)
                    GestureDetector(
                      onTap: () => setState(() => color = c),
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        width: 36,
                        decoration: BoxDecoration(
                          color: c,
                          shape: BoxShape.circle,
                          border: Border.all(color: c == color ? Colors.black87 : Colors.black12, width: c == color ? 3 : 1),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            TextField(
              controller: titleCon,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              decoration: const InputDecoration(hintText: 'Title', border: InputBorder.none),
            ),
            Expanded(
              child: TextField(
                controller: bodyCon,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(hintText: 'Write your note...', border: InputBorder.none),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
