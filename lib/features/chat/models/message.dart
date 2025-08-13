import 'package:equatable/equatable.dart';

enum MessageType { user, bot }

class Message extends Equatable {

  const Message({
    required this.id,
    required this.text,
    required this.type,
    required this.timestamp,
  });
  final String id;
  final String text;
  final MessageType type;
  final DateTime timestamp;

  Message copyWith({
    String? id,
    String? text,
    MessageType? type,
    DateTime? timestamp,
  }) {
    return Message(
      id: id ?? this.id,
      text: text ?? this.text,
      type: type ?? this.type,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  List<Object?> get props => [id, text, type, timestamp];
}
