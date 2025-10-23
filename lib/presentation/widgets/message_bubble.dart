import 'package:chatbot_app/core/entities/message_entity.dart';
import 'package:chatbot_app/presentation/providers/chat_provider.dart';
import 'package:chatbot_app/presentation/widgets/typing_indicator.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MessageBubble extends StatelessWidget {
  final MessageEntity message;

  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    if (message.role == 'user') {
      return UserBubble(message: message, colors: colors);
    } else {
      return BotBubble(message: message, colors: colors);
    }
  }
}

class UserBubble extends StatelessWidget {
  final MessageEntity message;
  final ColorScheme colors;

  const UserBubble({super.key, required this.message, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                message.content,
                style: TextStyle(color: colors.onPrimary),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class BotBubble extends StatelessWidget {
  final MessageEntity message;
  final ColorScheme colors;

  const BotBubble({super.key, required this.message, required this.colors});

  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();

    final isThinking =
        chatProvider.loading &&
        message.role == 'assistant' &&
        message == chatProvider.history.last &&
        message.content.isEmpty;

    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.8,
            child: isThinking
                ? TypingIndicator()
                : Text(
                    message.content,
                    style: TextStyle(color: colors.onSurface),
                  ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
