import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/chat_message.dart';
import '../models/conversation.dart';
import 'conversation_screen.dart';

class ChatboxScreen extends StatefulWidget {
  const ChatboxScreen({super.key});

  @override
  State<ChatboxScreen> createState() => _ChatboxScreenState();
}

class _ChatboxScreenState extends State<ChatboxScreen> {
  final List<ChatMessage> _messages = [];
  final List<Conversation> _conversations = [];
  final TextEditingController _controller = TextEditingController();
  bool _isGenerating = false;
  bool _showTypingPopup = false;

  static const _chips = [
    'Business names',
    'Human names',
    'Games names',
    'Pet names',
    'Dish names',
    'Character names',
  ];

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() => _showTypingPopup = _controller.text.isNotEmpty);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty || _isGenerating) return;

    final userMsg = ChatMessage(
      text: text,
      sender: MessageSender.user,
      timestamp: DateTime.now(),
    );
    setState(() {
      _messages.add(userMsg);
      _controller.clear();
      _isGenerating = true;
    });

    // Simulate bot response after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      final botMsg = ChatMessage(
        text: 'Here are some name suggestions for "$text": Alpha, Beta, Gamma, Delta, Epsilon.',
        sender: MessageSender.bot,
        timestamp: DateTime.now(),
      );
      setState(() {
        _messages.add(botMsg);
        _isGenerating = false;
        // Save conversation
        _conversations.insert(
          0,
          Conversation(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            messages: List.from(_messages),
            createdAt: DateTime.now(),
          ),
        );
      });
    });
  }

  void _stopGenerating() => setState(() => _isGenerating = false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chatbot AI'),
        actions: [
          IconButton(
            icon: const Icon(Icons.chat_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ConversationScreen(conversations: _conversations),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? _EmptyState(
                    chips: _chips,
                    onChipTap: (label) => setState(() => _controller.text = label),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _messages.length,
                    itemBuilder: (_, i) => _ChatBubble(message: _messages[i]),
                  ),
          ),
          if (_isGenerating)
            _StopGeneratingButton(onStop: _stopGenerating),
          _InputBar(
            controller: _controller,
            showTypingPopup: _showTypingPopup,
            isGenerating: _isGenerating,
            onSend: _sendMessage,
          ),
        ],
      ),
    );
  }
}

// --- Sub-widgets ---

class _EmptyState extends StatelessWidget {
  final List<String> chips;
  final ValueChanged<String> onChipTap;
  const _EmptyState({required this.chips, required this.onChipTap});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Robot mascot
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.smart_toy_outlined, size: 56, color: AppColors.primary),
            ),
            const SizedBox(height: 16),
            const Text(
              'Hi, you can ask me anything about names',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: AppColors.textLight),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: chips
                  .map((label) => ActionChip(
                        label: Text(label),
                        onPressed: () => onChipTap(label),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final ChatMessage message;
  const _ChatBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.sender == MessageSender.user;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        decoration: BoxDecoration(
          color: isUser ? AppColors.primary : Colors.white,
          border: isUser ? null : Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(16),
        ),
        child: isUser
            ? Text(message.text, style: const TextStyle(color: Colors.white))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(message.text, style: const TextStyle(color: AppColors.textDark)),
                  const SizedBox(height: 4),
                  const Icon(Icons.copy, size: 14, color: AppColors.textLight),
                ],
              ),
      ),
    );
  }
}

class _StopGeneratingButton extends StatelessWidget {
  final VoidCallback onStop;
  const _StopGeneratingButton({required this.onStop});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: OutlinedButton.icon(
        onPressed: onStop,
        icon: const Icon(Icons.stop_circle_outlined, size: 18),
        label: const Text('Stop generating...'),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  final TextEditingController controller;
  final bool showTypingPopup;
  final bool isGenerating;
  final VoidCallback onSend;

  const _InputBar({
    required this.controller,
    required this.showTypingPopup,
    required this.isGenerating,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showTypingPopup)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
            ),
            child: Row(
              children: const [
                Icon(Icons.mic, color: AppColors.primary, size: 28),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'You can ask me everything about names',
                    style: TextStyle(color: AppColors.textLight, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: 'Generate a name of ....',
                    suffixIcon: const Icon(Icons.mic_none),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: isGenerating ? null : onSend,
                child: CircleAvatar(
                  backgroundColor: isGenerating ? Colors.grey : AppColors.primary,
                  child: const Icon(Icons.send, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
