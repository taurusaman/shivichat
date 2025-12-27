import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mysivi_chat/features/chat/presentation/widgets/user_tile.dart';
import '../../domain/entities/user.dart';
import '../bloc/users/users_bloc.dart';
import 'chat_page.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<UsersBloc, UsersState>(
        builder: (context, state) {
          if (state is UsersLoaded) {
            return ListView.builder(
              key: const PageStorageKey('users_list'),
              itemCount: state.users.length,
              itemBuilder: (context, index) {
                final user = state.users[index];

                // return ListTile(
                //   leading: CircleAvatar(child: Text(user.initials)),
                //   title: Text(user.name),
                //   onTap: () {
                //     Navigator.push(
                //       context,
                //      MaterialPageRoute(
                //        builder: (_) => ChatPage(user: user),
                //       ),
                //     );
                //   },
                // );

                //seperated widget we are heading
                return UserTile(
                  name: user.name,
                  isOnline: index % 2 == 0, // mock online
                  subtitle: index % 2 == 0 ? 'Online' : '2 min ago',
                  onTap: () {
                    // Navigate to ChatPage
                    Navigator.push(
                      context,
                     MaterialPageRoute(
                       builder: (_) => ChatPage(user: user),
                      ),
                    );
                  },
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final name = await _showAddUserDialog(context);
          if (name != null && name.isNotEmpty) {
            context.read<UsersBloc>().add(AddUser(name));
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('User added: $name')));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<String?> _showAddUserDialog(BuildContext context) async {
    String name = '';
    return showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add User'),
          content: TextField(
            autofocus: true,
            decoration: const InputDecoration(hintText: 'Enter name'),
            onChanged: (value) => name = value,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(name),
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }
}
