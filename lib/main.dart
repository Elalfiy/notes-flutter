import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:notes_app/providers/notes_provider.dart';
import 'package:notes_app/screens/notes_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => NotesProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8D6E63)),
        scaffoldBackgroundColor: const Color(0xFFFBF7F2),
      ),
      home: const NotesScreen(),
    );
  }
}
