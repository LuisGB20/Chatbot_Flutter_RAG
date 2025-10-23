import 'dart:convert';
import 'package:chatbot_app/core/entities/message_entity.dart';
import 'package:chatbot_app/infrastructure/config/api_client.dart';
import 'package:chatbot_app/infrastructure/services/chat/chat_repository.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChatProvider extends ChangeNotifier {
  String message;
  bool loading;
  String error;
  List<MessageEntity> history;
  final ChatRepository chatRepo;

  static const _historyKey = 'chat_history';

  ChatProvider({ChatRepository? chatRepo, List<MessageEntity>? history})
      : chatRepo = chatRepo ?? ChatRepository(dio),
        message = '',
        loading = false,
        error = '',
        history = history ?? [] {
    _loadHistory();
  }

  String _mapErrorToMessage(Object error) {
    final msg = error.toString();
    if (msg.contains('SocketException')) {
      return 'Parece que no tienes conexión a internet';
    } else if (msg.contains('TimeoutException')) {
      return 'El servidor tardó demasiado en responder. Intenta de nuevo.';
    } else if (msg.contains('500')) {
      return 'Ocurrió un problema en el servidor. Estamos trabajando en ello.';
    } else {
      return 'Ocurrió un error inesperado. Por favor, inténtalo más tarde.';
    }
  }

  Future<void> _saveHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = history.map((m) => m.toJson()).toList();
    await prefs.setString(_historyKey, jsonEncode(jsonList));
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_historyKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      history = jsonList.map((e) => MessageEntity.fromJson(e)).toList();
      notifyListeners();
    }
  }

  Future<void> _addMessage(MessageEntity messageEntity) async {
    history.add(messageEntity);
    await _saveHistory();
    notifyListeners();
  }

  Future<String?> send(String question) async {
    loading = true;
    notifyListeners();

    await _addMessage(MessageEntity(role: 'user', content: question));

    final assistantMessage = MessageEntity(role: 'assistant', content: '');
    await _addMessage(assistantMessage);

    try {
      final response = await chatRepo.ask(question, history);

      final index = history.indexOf(assistantMessage);
      if (index != -1) {
        history[index] =
            MessageEntity(role: 'assistant', content: response.answer);
        await _saveHistory();
        notifyListeners();
      }

      return response.answer;
    } catch (e) {
      error = _mapErrorToMessage(e);
      debugPrint('ChatProvider error: $e');

      final index = history.indexOf(assistantMessage);
      if (index != -1) {
        history[index] = MessageEntity(role: 'assistant', content: error);
        await _saveHistory();
        notifyListeners();
      }
      return null;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

}
