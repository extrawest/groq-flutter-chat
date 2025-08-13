class AppConstants {
  // API Configuration
  static const String groqModel = 'llama-3.1-8b-instant';
  
  // UI Constants
  static const double messageBubbleRadius = 16.0;
  static const double messagePadding = 12.0;
  static const double inputFieldRadius = 24.0;
  static const double avatarSize = 32.0;
  
  // Animation Durations
  static const Duration scrollAnimationDuration = Duration(milliseconds: 300);
  static const Duration typingIndicatorDelay = Duration(milliseconds: 500);
  
  // Message Constraints
  static const int maxMessageLength = 1000;
  static const int maxChatHistory = 100;
}
