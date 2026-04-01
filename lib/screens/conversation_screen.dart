import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/conversation.dart';

class ConversationScreen extends StatelessWidget {
  final List<Conversation> conversations;
  const ConversationScreen({super.key, required this.conversations});

  @override
  Widget build(BuildContext context) {
    final sorted = [...conversations]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversation'),
        leading: BackButton(onPressed: () => Navigator.pop(context)),
      ),
      body: sorted.isEmpty
          ? const Center(child: Text('No conversations yet'))
          : ListView.builder(
              itemCount: sorted.length,
              itemBuilder: (_, i) => _ConversationCard(conversation: sorted[i]),
            ),
    );
  }
}

class _ConversationCard extends StatelessWidget {
  final Conversation conversation;
  const _ConversationCard({required this.conversation});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundColor: AppColors.primary,
        child: Icon(Icons.chat_bubble_outline, color: Colors.white, size: 18),
      ),
      title: Text(
        conversation.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        conversation.preview,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: AppColors.textLight),
      ),
      trailing: const Icon(Icons.more_vert),
    );
  }
}
