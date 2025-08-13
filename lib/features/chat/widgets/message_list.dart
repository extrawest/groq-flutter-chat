import 'package:flutter/material.dart';

import 'package:groq_chat/features/chat/models/message.dart';
import 'package:groq_chat/core/constants/app_constants.dart';
import 'package:groq_chat/features/chat/widgets/message_bubble.dart';

class MessageList extends StatefulWidget {

  const MessageList({
    super.key,
    required this.messages,
    required this.isWaitingForResponse,
  });
  final List<Message> messages;
  final bool isWaitingForResponse;

  @override
  State<MessageList> createState() => _MessageListState();
}

class _MessageListState extends State<MessageList> with WidgetsBindingObserver {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      // Prevent scroll physics from causing jumps during keyboard dismissal
      physics: const ClampingScrollPhysics(),
      itemCount: widget.messages.length + (widget.isWaitingForResponse ? 1 : 0),
      itemBuilder: (context, index) {
        if (index < widget.messages.length) {
          return MessageBubble(message: widget.messages[index]);
        } else {
          // Show typing indicator
          return _buildTypingIndicator();
        }
      },
    );
  }

  Widget _buildTypingIndicator() {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(right: 50, bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: AppConstants.avatarSize / 2,
            backgroundColor: theme.colorScheme.primary,
            child: Icon(
              Icons.smart_toy,
              color: theme.colorScheme.onPrimary,
              size: 20,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.all(AppConstants.messagePadding),
            decoration: BoxDecoration(
              color: theme.brightness == Brightness.dark
                  ? const Color(0xFF2C2C2E)
                  : const Color(0xFFF2F2F7),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppConstants.messageBubbleRadius),
                topRight: Radius.circular(AppConstants.messageBubbleRadius),
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(AppConstants.messageBubbleRadius),
              ),
            ),
            child: _TypingIndicator(),
          ),
        ],
      ),
    );
  }
}

class _TypingIndicator extends StatefulWidget {
  @override
  _TypingIndicatorState createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<_TypingIndicator>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            final delay = index * 0.2;
            final opacity = (_animation.value - delay).clamp(0.0, 1.0);
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              child: Opacity(
                opacity: (opacity * 2 - 1).abs(),
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.6),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
