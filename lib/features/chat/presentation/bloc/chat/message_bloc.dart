import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/message.dart';
import '../../../domain/repositories/message_repository.dart';

abstract class MessageEvent {}
class LoadMessages extends MessageEvent {
  final String userId;
  LoadMessages(this.userId);
}
class SendMessage extends MessageEvent {
  final Message message;
  SendMessage(this.message);
}
class FetchReceiverMessage extends MessageEvent {
  final String userId;
  FetchReceiverMessage(this.userId);
}

abstract class MessageState {}
class MessagesInitial extends MessageState {}
class MessagesLoaded extends MessageState {
  final List<Message> messages;
  MessagesLoaded(this.messages);
}
class ReceiverMessageLoaded extends MessageState {
  final Message message;
  ReceiverMessageLoaded(this.message);
}

class MessageBloc extends Bloc<MessageEvent, MessageState> {
  final MessageRepository messageRepository;
  MessageBloc(this.messageRepository) : super(MessagesInitial()) {
    on<LoadMessages>((event, emit) async {
      final messages = await messageRepository.getMessages(event.userId);
      emit(MessagesLoaded(messages));
    });
    on<SendMessage>((event, emit) async {
      await messageRepository.sendMessage(event.message);
      final messages = await messageRepository.getMessages(event.message.id);
      emit(MessagesLoaded(messages));
    });
    on<FetchReceiverMessage>((event, emit) async {
      try {
        final message = await messageRepository.fetchReceiverMessage(userId: event.userId);
        final messages = await messageRepository.getMessages(event.userId);
        emit(MessagesLoaded(messages));
      } catch (_) {
        final fallback = Message(
          id: event.userId,
          text: 'Could not fetch reply',
          isSender: false,
          time: DateTime.now(),
        );
        await messageRepository.sendMessage(fallback);
        final messages = await messageRepository.getMessages(event.userId);
        emit(MessagesLoaded(messages));
      }
    });
  }
}
