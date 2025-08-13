import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:groq_chat/features/chat/bloc/chat_bloc.dart';
import 'package:groq_chat/features/chat/bloc/chat_event.dart';
import 'package:groq_chat/features/chat/models/chat_state.dart';
import 'package:groq_chat/features/chat/widgets/message_list.dart';
import 'package:groq_chat/features/chat/widgets/chat_input.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChatBloc()..add(ChatStarted()),
      child: const _ChatScreenView(),
    );
  }
}

class _ChatScreenView extends StatelessWidget {
  const _ChatScreenView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GROQ Chat'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<ChatBloc>().add(ChatCleared());
            },
            icon: const Icon(Icons.refresh),
            tooltip: 'Clear Chat',
          ),
        ],
      ),
      body: BlocConsumer<ChatBloc, ChatState>(
        listener: (context, state) {
          if (state is ChatError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Theme.of(context).colorScheme.error,
                action: SnackBarAction(
                  label: 'Dismiss',
                  textColor: Theme.of(context).colorScheme.onError,
                  onPressed: () {
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  },
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: _buildMessageArea(state),
              ),
              _buildInputArea(context, state),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMessageArea(ChatState state) {
    if (state is ChatInitial || state is ChatLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (state is ChatLoaded) {
      if (state.messages.isEmpty) {
        return _buildEmptyState();
      }
      
      return MessageList(
        messages: state.messages,
        isWaitingForResponse: state.isWaitingForResponse,
      );
    }

    if (state is ChatError) {
      return MessageList(
        messages: state.messages,
        isWaitingForResponse: false,
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chat_bubble_outline,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Start a conversation with GROQ AI',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Send a message to begin',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputArea(BuildContext context, ChatState state) {
    final isEnabled = state is ChatLoaded && !state.isWaitingForResponse;
    
    return ChatInput(
      isEnabled: isEnabled,
      onMessageSent: (message) {
        context.read<ChatBloc>().add(MessageSent(message: message));
      },
    );
  }
}
