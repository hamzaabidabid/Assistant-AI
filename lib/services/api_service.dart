// lib/services/api_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // IMPORTANT :
  // - Si vous testez sur un émulateur Android, utilisez '10.0.2.2' au lieu de 'localhost'.
  // - Si vous testez sur un appareil physique, utilisez l'adresse IP de votre machine sur le réseau local (ex: '192.168.1.10').
  static const String _baseUrl = 'http://10.0.2.2:8090/api/chatbot';

  Future<String> askQuestion(String question) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/ask'),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode({'question': question}),
      );

      if (response.statusCode == 200) {
        // Le backend renvoie du texte brut, donc nous décodons la réponse en UTF-8
        // pour gérer correctement les caractères spéciaux (accents, etc.).
        return utf8.decode(response.bodyBytes);
      } else {
        // Gérer les erreurs serveur
        throw Exception('Erreur du serveur: ${response.statusCode} ${response.body}');
      }
    } catch (e) {
      // Gérer les erreurs de connexion
      throw Exception('Impossible de contacter le serveur: $e');
    }
  }
}