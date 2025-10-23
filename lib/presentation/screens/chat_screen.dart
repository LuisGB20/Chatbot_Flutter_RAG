import 'package:chatbot_app/presentation/providers/chat_provider.dart';
import 'package:chatbot_app/presentation/providers/theme_provider.dart';
import 'package:chatbot_app/presentation/widgets/input_bar.dart';
import 'package:chatbot_app/presentation/widgets/message_bubble.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage('https://iili.io/HOvVhE7.png'),
          ),
        ),
        title: const Text('MenuBot'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(
              themeProvider.themeMode == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () {
              themeProvider.setThemeMode(
                themeProvider.themeMode == ThemeMode.dark
                    ? ThemeMode.light
                    : ThemeMode.dark,
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: _ChatView(),
      ),
    );
  }
}

class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (chatProvider.error.isNotEmpty) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(chatProvider.error)));
        chatProvider.error = '';
      }
    });

    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: ListView.builder(
                itemCount: chatProvider.history.length,
                itemBuilder: (context, index) {
                  final messageElement = chatProvider.history[index];
                  return MessageBubble(message: messageElement);
                },
              ),
            ),
          ),
          MessageInputBar(onValue: chatProvider.send),
        ],
      ),
    );
  }
}
