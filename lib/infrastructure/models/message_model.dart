class MessageResponse {
  final String answer;

  MessageResponse({required this.answer});

  factory MessageResponse.fromJson(Map<String, dynamic> json) {
    return MessageResponse(answer: json['answer']);
  }
}