import 'package:chatbot_app/core/entities/message_entity.dart';
import 'package:chatbot_app/infrastructure/models/message_model.dart';
import 'package:dio/dio.dart';

class ChatRepository {
  final Dio dio;

  ChatRepository(this.dio);

  Future<String> getHealth() async {
    final response = await dio.get('/health');
    return response.data;
  }

  Future<MessageResponse> ask(
    String message,
    List<MessageEntity> history,
  ) async {
    final body = {
      'message': message,
      'history': history
          .map((m) => {'role': m.role, 'content': m.content})
          .toList(),
    };

    try {
      final response = await dio.post('/chat', data: body);
      return MessageResponse.fromJson(response.data);
    } catch (e) {
      if (e is DioException) {
        throw Exception('Error de conexión: ${e.message}');
      } else {
        throw Exception('Error desconocido: $e');
      }
    }
  }
}
