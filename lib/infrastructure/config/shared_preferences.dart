import 'dart:convert';
import 'package:chatbot_app/core/entities/message_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChatStorage {
  static const _historyKey = 'chat_history';

  static Future<void> saveHistory(List<MessageEntity> history) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = history.map((m) => m.toJson()).toList();
    await prefs.setString(_historyKey, jsonEncode(jsonList));
  }

  static Future<List<MessageEntity>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_historyKey);
    if (jsonString == null) return [];
    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList.map((e) => MessageEntity.fromJson(e)).toList();
  }
}
