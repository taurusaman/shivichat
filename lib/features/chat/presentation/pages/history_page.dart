import 'package:flutter/material.dart';
import 'package:mysivi_chat/features/chat/presentation/widgets/chat_history_tile.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: const PageStorageKey('chat_history_list'),
      children: const [
        ChatHistoryTile(
          name: 'Alice Johnson',
          message: 'See you tomorrow!',
          time: '2 min ago',
          unread: 2,
        ),
        ChatHistoryTile(
          name: 'Bob Smith',
          message: 'Thanks for the help',
          time: '10 min ago',
          unread: 0,
        ),
        ChatHistoryTile(
          name: 'Carol Williams',
          message: 'Let’s catch up soon',
          time: '1 hour ago',
          unread: 1,
        ),
      ],
    );
  }
}
