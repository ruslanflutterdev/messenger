import 'package:flutter/material.dart';
import 'contacts_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( // Создает корневой виджет MaterialApp, который управляет темой и навигацией приложения.
      title: 'Messenger',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
      ),
      home: const ContactsScreen(), // Указывает, что при запуске откроется экран ContactsScreen.
    );
  }
}
