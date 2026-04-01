import 'chat_message.dart';

class Conversation {
  final String id;
  final List<ChatMessage> messages;
  final DateTime createdAt;

  const Conversation({
    required this.id,
    required this.messages,
    required this.createdAt,
  });

  String get title => messages
      .firstWhere(
        (m) => m.sender == MessageSender.user,
        orElse: () => messages.first,
      )
      .text;

  String get preview {
    if (messages.isEmpty) return '';
    final bot = messages.firstWhere(
      (m) => m.sender == MessageSender.bot,
      orElse: () => messages.last,
    );
    return bot.text.length > 60 ? '${bot.text.substring(0, 60)}...' : bot.text;
  }
}
