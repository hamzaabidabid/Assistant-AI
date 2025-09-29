// lib/main.dart

import 'package:flutter/material.dart';
import 'package:assistai_app/screens/chat_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StarklyAI',
      theme: ThemeData(
        // Palette de couleurs inspirée du design
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5B21B6), // Violet principal
          primary: const Color(0xFF5B21B6),
          secondary: const Color(0xFF4C1D95), // Violet plus foncé pour le bot
          background: const Color(0xFFF3F4F6), // Fond gris très clair
          onBackground: Colors.black,
          surface: Colors.white, // Couleur des cartes, champs de texte
          onSurface: Colors.black,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto', // Police propre et moderne
      ),
      debugShowCheckedModeBanner: false,
      home: const ChatScreen(),
    );
  }
}