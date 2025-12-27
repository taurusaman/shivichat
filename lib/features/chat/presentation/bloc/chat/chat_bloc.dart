import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/chat.dart';
import '../../../domain/repositories/chat_repository.dart';

abstract class ChatEvent {}
class LoadChats extends ChatEvent {}

abstract class ChatState {}
class ChatsInitial extends ChatState {}
class ChatsLoaded extends ChatState {
  final List<Chat> chats;
  ChatsLoaded(this.chats);
}

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository chatRepository;
  ChatBloc(this.chatRepository) : super(ChatsInitial()) {
    on<LoadChats>((event, emit) async {
      final chats = await chatRepository.getChats();
      emit(ChatsLoaded(chats));
    });
  }
}
