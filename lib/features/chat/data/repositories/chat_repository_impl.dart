import '../../domain/entities/chat.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/message.dart';
import '../../domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final List<Chat> _chats = [];

  @override
  Future<List<Chat>> getChats() async {
    return _chats;
  }

  void addChat(Chat chat) {
    _chats.add(chat);
  }
}
