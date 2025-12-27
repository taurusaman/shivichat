import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final List<User> _users = [
    User(id: '1', name: 'Aman'),
    User(id: '2', name: 'Anjali'),
    User(id: '3', name: 'Tanishq'),
    User(id: '4', name: 'Allen'),
  ];

  @override
  Future<List<User>> getUsers() async {
    return _users;
  }

  @override
  Future<void> addUser(User user) async {
    _users.add(user);
  }
}
