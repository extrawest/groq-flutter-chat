import 'package:equatable/equatable.dart';

abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object?> get props => [];
}

class ChatStarted extends ChatEvent {}

class MessageSent extends ChatEvent {

  const MessageSent({required this.message});
  final String message;

  @override
  List<Object?> get props => [message];
}

class ChatCleared extends ChatEvent {}
