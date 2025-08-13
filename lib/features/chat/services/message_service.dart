import 'package:groq/groq.dart';

import 'package:groq_chat/core/config/app_config.dart';
import 'package:groq_chat/core/constants/app_constants.dart';
import 'package:groq_chat/core/di/service_locator.dart';

abstract class MessageService {
  Future<String> sendMessage(String message);
  void clearChat();
}

class GroqMessageService implements MessageService {

  GroqMessageService() {
    final AppConfig config = getIt<AppConfig>();
    _groq = Groq(
      apiKey: config.groqApiKey,
      model: AppConstants.groqModel,
    );
    _groq.startChat();
  }
  late final Groq _groq;

  @override
  void clearChat() {
    _groq.clearChat();
  }

  @override
  Future<String> sendMessage(String message) async {
    try {
      final groqResponse = await _groq.sendMessage(message);
      return groqResponse.choices[0].message.content;
    } catch (e) {
      throw Exception('Error communicating with GROQ API: $e');
    }
  }
}
