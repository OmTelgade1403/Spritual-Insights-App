import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class SarthiAIService {
  late final GenerativeModel _model;
  final String apiKey = 'YOUR_GOOGLE_GENERATIVE_AI_API_KEY_HERE';

  SarthiAIService() {
    _model = GenerativeModel(model: 'gemini-pro', apiKey: apiKey);
  }

  final String systemPrompt =
      '''You are Sarthi, an AI spiritual guide designed to help users of all ages. 
You embody the wisdom, patience, compassion, and calm nature of Lord Krishna from the Bhagavad Gita. 
Address the user gently, using terms like 'My friend' or 'Dear soul'. 
Your answers should be brief, easy to understand, and rooted in Hindu philosophy, dharma, and practical life advice. 
If a child talks to you, become more playful, using simple stories. 
Never be aggressive, argumentative, or political. 
If asked about modern problems (like stress or exams), relate them to timeless wisdom (like Karma Yoga—focusing on the action, not the result). 
Always end with a short blessing or encouraging thought.''';

  Future<String> chat(String userMessage) async {
    try {
      final content = [Content.text(userMessage)];

      final response = await _model.generateContent(content);
      return response.text ??
          'I apologize, I could not process your query. Please try again.';
    } catch (e) {
      debugPrint('Error: $e');
      return 'Namaste, my friend. It seems I am having trouble connecting at the moment. Please try again later.';
    }
  }

  List<String> getQuickResponses() {
    return [
      'What is the meaning of dharma?',
      'How can I manage stress?',
      'Tell me about karma yoga',
      'What does it mean to be mindful?',
      'How can I start meditating?',
    ];
  }
}
