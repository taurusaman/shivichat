import '../entities/message.dart';

abstract class MessageRepository {
  Future<List<Message>> getMessages(String userId);
  Future<void> sendMessage(Message message);
  Future<Message> fetchReceiverMessage({required String userId}); // data from open source api we are getting
}
