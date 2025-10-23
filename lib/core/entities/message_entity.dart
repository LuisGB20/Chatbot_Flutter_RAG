class MessageEntity {
  final String role;
  final String content;

  MessageEntity({required this.role, required this.content});

  Map<String, dynamic> toJson() => {
        'role': role,
        'content': content,
      };

  factory MessageEntity.fromJson(Map<String, dynamic> json) {
    return MessageEntity(
      role: json['role'],
      content: json['content'],
    );
  }
}
