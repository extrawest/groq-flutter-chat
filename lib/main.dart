import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:groq_chat/core/config/app_config.dart';
import 'package:groq_chat/core/di/service_locator.dart';
import 'package:groq_chat/core/theme/app_theme.dart';
import 'package:groq_chat/features/chat/screens/chat_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  final config = AppConfig.fromEnv(
    groqApiKey: dotenv.env['GROQ_API_KEY'] ?? '',
  );
  await ServiceLocator.init(config);
  
  runApp(const GroqChatApp());
}

class GroqChatApp extends StatelessWidget {
  const GroqChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GROQ Chat',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const ChatScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
