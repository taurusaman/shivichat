import 'user.dart';
import 'message.dart';

class Chat {
  final User user;
  final List<Message> messages;

  Chat({required this.user, required this.messages});
}
