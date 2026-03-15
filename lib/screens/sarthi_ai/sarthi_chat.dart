import 'package:flutter/material.dart';
import '../../config/theme.dart';

class SarthiChat extends StatefulWidget {
  const SarthiChat({super.key});

  @override
  State<SarthiChat> createState() => _SarthiChatState();
}

class _SarthiChatState extends State<SarthiChat> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [
    {
      'text':
          'Namaste, my friend! 🙏 I am Sarthi, your spiritual guide. How can I help you today?',
      'isUser': false,
      'timestamp': DateTime.now(),
    },
  ];
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.calmWhite,
      appBar: AppBar(
        title: const Text('🤖 Sarthi - Your Spiritual Guide'),
        backgroundColor: AppTheme.calmWhite,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Chat Messages
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                itemCount: _messages.length,
                reverse: true,
                itemBuilder: (context, index) {
                  final messageIndex = _messages.length - 1 - index;
                  final message = _messages[messageIndex];

                  return Align(
                    alignment: message['isUser']
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: message['isUser']
                            ? AppTheme.deepSaffron
                            : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: !message['isUser']
                            ? Border.all(
                                color:
                                    AppTheme.deepSaffron.withValues(alpha: 0.2),
                              )
                            : null,
                      ),
                      child: Text(
                        message['text'] as String,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: message['isUser']
                                  ? Colors.white
                                  : AppTheme.darkSpiritBlue,
                            ),
                      ),
                    ),
                  );
                },
              ),
            ),
            // Input Field
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: Colors.grey.withValues(alpha: 0.2)),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: 'Ask Sarthi anything...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                      ),
                      maxLines: null,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _isLoading
                      ? const SizedBox(
                          width: 40,
                          height: 40,
                          child: CircularProgressIndicator(
                            color: AppTheme.deepSaffron,
                          ),
                        )
                      : FloatingActionButton(
                          onPressed: _sendMessage,
                          backgroundColor: AppTheme.deepSaffron,
                          mini: true,
                          child: const Icon(Icons.send),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _sendMessage() async {
    if (_messageController.text.isEmpty) return;

    final userMessage = _messageController.text;
    _messageController.clear();

    setState(() {
      _messages.add({
        'text': userMessage,
        'isUser': true,
        'timestamp': DateTime.now(),
      });
      _isLoading = true;
    });

    // Simulate AI response (in real app, call your API)
    await Future.delayed(const Duration(seconds: 2));

    final responses = [
      'That\'s a wonderful question! In the Bhagavad Gita, Lord Krishna teaches us about dharma (duty) and the importance of following our righteous path.',
      'I appreciate your thoughtfulness, dear soul. Remember that every action has consequences, and we should focus on our duty without attachment to the results (Karma Yoga).',
      'This is indeed a beautiful inquiry! The path to inner peace begins with understanding yourself. Meditate on this, and the answers will come naturally.',
      'You are blessed to seek such wisdom. The Vedas teach us that the ultimate truth lies within our hearts. Continue your spiritual practice with dedication.',
    ];

    final randomResponse = responses[_messages.length % responses.length];

    setState(() {
      _messages.add({
        'text': randomResponse,
        'isUser': false,
        'timestamp': DateTime.now(),
      });
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }
}
