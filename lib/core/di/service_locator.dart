import 'package:get_it/get_it.dart';

import 'package:groq_chat/core/config/app_config.dart';
import 'package:groq_chat/features/chat/services/message_service.dart';

final GetIt getIt = GetIt.instance;

class ServiceLocator {
  static Future<void> init(AppConfig config) async {
    getIt.registerSingleton<AppConfig>(config);
    getIt.registerSingleton<MessageService>(GroqMessageService());
  }

  static void reset() {
    getIt.reset();
  }
}
