// lib/screens/chat_screen.dart

import 'package:flutter/material.dart';
import 'package:assistai_app/models/chat_message.dart';
import 'package:assistai_app/services/api_service.dart';
import 'package:assistai_app/widgets/message_bubble.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<ChatMessage> _messages = [];
  final ApiService _apiService = ApiService();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _addBotMessage(
        "Bonjour ! Je suis votre assistant médical virtuel.\n\n"
            "Décrivez-moi vos symptômes et je vous fournirai des informations générales.\n\n"
            "Important : Je ne suis pas un médecin. Pour tout diagnostic, veuillez consulter un professionnel de santé."
    );
  }

  void _addBotMessage(String text) {
    setState(() {
      _messages.insert(0, ChatMessage(text: text, isUser: false, timestamp: DateTime.now()));
    });
  }

  void _sendMessage({String? text}) async {
    final messageText = text ?? _controller.text.trim();
    if (messageText.isEmpty) return;

    _controller.clear();
    setState(() {
      _messages.insert(0, ChatMessage(text: messageText, isUser: true, timestamp: DateTime.now()));
      _isLoading = true;
    });

    try {
      final response = await _apiService.askQuestion(messageText);
      _addBotMessage(response);
    } catch (e) {
      _addBotMessage("Désolé, une erreur est survenue. Veuillez réessayer.");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: MessageBubble(message: _messages[index]),
                );
              },
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 4.0),
              child: LinearProgressIndicator(),
            ),
          _buildSuggestionChips(),
          _buildTextComposer(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final theme = Theme.of(context);
    return AppBar(
      backgroundColor: theme.colorScheme.primary,
      elevation: 0,
      leadingWidth: 40,
      leading: const Padding(
        padding: EdgeInsets.only(left: 16.0),
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: Padding(
            padding: EdgeInsets.all(4.0),
            child: Image(image: AssetImage('assets/images/bot_avatar.png')),
          ),
        ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('StarklyAI', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.greenAccent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 4),
              const Text('Online', style: TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.remove, color: Colors.white),
          onPressed: () { /* Action pour minimiser */ },
        ),
      ],
    );
  }

  Widget _buildSuggestionChips() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 16.0),
        child: Row(
          children: [
            _SuggestionChip(
              icon: Icons.thermostat,
              label: 'J\'ai de la fièvre',
              onTap: () => _sendMessage(text: 'J\'ai de la fièvre et des frissons'),
            ),
            _SuggestionChip(
              icon: Icons.sentiment_very_dissatisfied,
              label: 'J\'ai mal à la tête',
              onTap: () => _sendMessage(text: 'J\'ai un mal de tête persistant'),
            ),
            _SuggestionChip(
              icon: Icons.sick_outlined,
              label: 'J\'ai mal à la gorge',
              onTap: () => _sendMessage(text: 'J\'ai mal à la gorge et je tousse'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextComposer() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      color: Colors.white,
      child: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.background,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  onSubmitted: (_) => _sendMessage(),
                  decoration: const InputDecoration.collapsed(
                    hintText: 'Type your message here...',
                    hintStyle: TextStyle(color: Colors.grey),
                  ),
                  style: const TextStyle(color: Colors.black),
                ),
              ),
              IconButton(
                icon: Icon(Icons.send, color: Theme.of(context).colorScheme.primary),
                onPressed: _isLoading ? null : () => _sendMessage(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget interne pour les puces de suggestion
class _SuggestionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SuggestionChip({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8.0),
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.background,
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: Colors.grey[700]),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(color: Colors.grey[800])),
          ],
        ),
      ),
    );
  }
}