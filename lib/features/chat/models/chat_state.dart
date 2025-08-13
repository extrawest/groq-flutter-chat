import 'package:equatable/equatable.dart';
import 'package:groq_chat/features/chat/models/message.dart';

abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object?> get props => [];
}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {
  const ChatLoading({required this.messages});
  final List<Message> messages;

  @override
  List<Object?> get props => [messages];
}

class ChatLoaded extends ChatState {
  const ChatLoaded({
    required this.messages,
    this.isWaitingForResponse = false,
  });
  final List<Message> messages;
  final bool isWaitingForResponse;

  ChatLoaded copyWith({
    List<Message>? messages,
    bool? isWaitingForResponse,
  }) {
    return ChatLoaded(
      messages: messages ?? this.messages,
      isWaitingForResponse: isWaitingForResponse ?? this.isWaitingForResponse,
    );
  }

  @override
  List<Object?> get props => [messages, isWaitingForResponse];
}

class ChatError extends ChatState {
  const ChatError({
    required this.message,
    required this.messages,
  });
  final String message;
  final List<Message> messages;

  @override
  List<Object?> get props => [message, messages];
}
