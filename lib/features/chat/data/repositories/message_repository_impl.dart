import 'dart:math';
import '../../domain/entities/message.dart';
import '../../domain/repositories/message_repository.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class MessageRepositoryImpl implements MessageRepository {
  final List<Message> _messages = [];

  @override
  Future<List<Message>> getMessages(String userId) async {
    return _messages.where((m) => m.id == userId).toList();
    //return _messages;
  }

  @override
  Future<void> sendMessage(Message message) async {
    _messages.add(message);
  }

  @override
  Future<Message> fetchReceiverMessage({required String userId}) async {
    final response = await http.get(Uri.parse('https://dummyjson.com/comments?limit=10'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final comments = data['comments'] as List<dynamic>;
      if (comments.isNotEmpty) {
        final randomComment = comments[Random().nextInt(comments.length)];
        final receiverMessage = Message(
          id: userId,
          text: randomComment['body'],
          isSender: false,
          time: DateTime.now(),
        );
        _messages.add(receiverMessage);
        return receiverMessage;
      } else {
        final receiverMessage = Message(
          id: userId,
          text: 'No comments found.',
          isSender: false,
          time: DateTime.now(),
        );
        _messages.add(receiverMessage);
        return receiverMessage;
      }
    } else {
      throw Exception('Failed to fetch receiver message');
    }
  }
}
