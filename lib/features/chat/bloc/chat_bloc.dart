import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import 'package:groq_chat/features/chat/models/message.dart';
import 'package:groq_chat/features/chat/models/chat_state.dart';
import 'package:groq_chat/features/chat/services/message_service.dart';
import 'package:groq_chat/features/chat/bloc/chat_event.dart';
import 'package:groq_chat/core/di/service_locator.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {

  ChatBloc() : super(ChatInitial()) {
    on<ChatStarted>(_onChatStarted);
    on<MessageSent>(_onMessageSent);
    on<ChatCleared>(_onChatCleared);
  }
  final MessageService _messageService = getIt<MessageService>();
  final Uuid _uuid = const Uuid();

  void _onChatStarted(ChatStarted event, Emitter<ChatState> emit) {
    emit(const ChatLoaded(messages: []));
  }

  Future<void> _onMessageSent(
      MessageSent event, Emitter<ChatState> emit) async {
    if (state is! ChatLoaded) return;

    final currentState = state as ChatLoaded;

    // Don't allow sending new messages while waiting for response
    if (currentState.isWaitingForResponse) return;

    final userMessage = Message(
      id: _uuid.v4(),
      text: event.message,
      type: MessageType.user,
      timestamp: DateTime.now(),
    );

    final updatedMessages = List<Message>.from(currentState.messages)
      ..add(userMessage);

    emit(ChatLoaded(
      messages: updatedMessages,
      isWaitingForResponse: true,
    ));

    try {
      final aiResponse = await _messageService.sendMessage(event.message);

      final botMessage = Message(
        id: _uuid.v4(),
        text: aiResponse,
        type: MessageType.bot,
        timestamp: DateTime.now(),
      );

      final finalMessages = List<Message>.from(updatedMessages)
        ..add(botMessage);

      emit(ChatLoaded(
        messages: finalMessages,
        isWaitingForResponse: false,
      ));
    } catch (e) {
      emit(ChatError(
        message: 'Failed to get AI response: ${e.toString()}',
        messages: updatedMessages,
      ));

      // Return to loaded state after error
      emit(ChatLoaded(
        messages: updatedMessages,
        isWaitingForResponse: false,
      ));
    }
  }

  void _onChatCleared(ChatCleared event, Emitter<ChatState> emit) {
    emit(const ChatLoaded(messages: []));
    _messageService.clearChat();
  }
}
