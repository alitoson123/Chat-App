class ChatModel {
  final String message;
  final String id;

  ChatModel({required this.id, required this.message});

  factory ChatModel.fromJson(jsondata) {
    return ChatModel(message: jsondata['message'], id: jsondata['id']);
  }
}
