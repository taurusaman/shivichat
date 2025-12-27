import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/user.dart';
import '../../../domain/repositories/user_repository.dart';

abstract class UsersEvent {}
class LoadUsers extends UsersEvent {}
class AddUser extends UsersEvent {
  final String name;
  AddUser(this.name);
}

abstract class UsersState {}
class UsersInitial extends UsersState {}
class UsersLoaded extends UsersState {
  final List<User> users;
  UsersLoaded(this.users);
}

class UsersBloc extends Bloc<UsersEvent, UsersState> {
  final UserRepository userRepository;
  UsersBloc(this.userRepository) : super(UsersInitial()) {
    on<LoadUsers>((event, emit) async {
      final users = await userRepository.getUsers();
      emit(UsersLoaded(users));
    });
    on<AddUser>((event, emit) async {
      final user = User(id: DateTime.now().millisecondsSinceEpoch.toString(), name: event.name);
      await userRepository.addUser(user);
      final users = await userRepository.getUsers();
      emit(UsersLoaded(users));
    });
  }
}
