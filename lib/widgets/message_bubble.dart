// lib/widgets/message_bubble.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:assistai_app/models/chat_message.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isUser = message.isUser;
    final time = DateFormat('HH:mm').format(message.timestamp);

    // Le widget principal est une Row pour aligner l'avatar et la bulle
    return Row(
      mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Affiche l'avatar du bot (à gauche)
        if (!isUser)
          const Padding(
            padding: EdgeInsets.only(right: 8.0, bottom: 25), // Ajustement du padding
            child: CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage('assets/images/bot_avatar.png'),
            ),
          ),

        // Utilise un Container avec des contraintes pour la bulle principale
        Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.7, // Limite la largeur max
          ),
          child: Column(
            crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 18),
                decoration: BoxDecoration(
                  color: isUser ? theme.colorScheme.background : theme.colorScheme.secondary,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(20),
                    topRight: const Radius.circular(20),
                    bottomLeft: isUser ? const Radius.circular(20) : const Radius.circular(4),
                    bottomRight: isUser ? const Radius.circular(4) : const Radius.circular(20),
                  ),
                ),
                child: Text(
                  message.text,
                  style: TextStyle(
                    color: isUser ? theme.colorScheme.onBackground : Colors.white,
                    fontSize: 15,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min, // Très important !
                  children: [
                    Text(
                      time,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                    if (isUser) ...[
                      const SizedBox(width: 4),
                      const Icon(Icons.done_all, size: 16, color: Colors.blueAccent),
                    ]
                  ],
                ),
              ),
            ],
          ),
        ),

        // Affiche l'avatar de l'utilisateur (à droite)
        if (isUser)
          const Padding(
            padding: EdgeInsets.only(left: 8.0, bottom: 25), // Ajustement du padding
            child: CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage('assets/images/user_avatar.png'),
            ),
          ),
      ],
    );
  }
}