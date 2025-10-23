import 'package:chatbot_app/presentation/providers/chat_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MessageInputBar extends StatelessWidget {
  final ValueChanged<String> onValue;

  const MessageInputBar({super.key, required this.onValue});

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController();
    final focusNode = FocusNode();
    final chatProvider = context.watch<ChatProvider>();
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          // TextField ocupa todo el espacio disponible
          Expanded(
            child: TextField(
              controller: textController,
              focusNode: focusNode,
              enabled: !chatProvider.loading,
              decoration: InputDecoration(
                hintText: chatProvider.loading
                    ? 'Esperando respuesta...'
                    : 'Pregunta lo que necesites saber',
                filled: true,
                fillColor: colorScheme.surface,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: BorderSide.none,
                ),
              ),
              style: TextStyle(
                color: colorScheme.onSurface,
              ),
              onSubmitted: (value) {
                if (value.trim().isEmpty || chatProvider.loading) return;
                onValue(value);
                textController.clear();
                focusNode.requestFocus();
              },
            ),
          ),
          const SizedBox(width: 8),
          // Botón de enviar
          Container(
            decoration: BoxDecoration(
              color: chatProvider.loading
                  ? Colors.grey
                  : colorScheme.primary,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(
                Icons.send_rounded,
                color: colorScheme.onPrimary,
              ),
              onPressed: chatProvider.loading
                  ? null
                  : () {
                      final textValue = textController.text.trim();
                      if (textValue.isEmpty) return;
                      onValue(textValue);
                      textController.clear();
                      focusNode.requestFocus();
                    },
            ),
          ),
        ],
      ),
    );
  }
}
