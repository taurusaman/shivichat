import 'package:flutter/material.dart';
import 'package:mysivi_chat/features/chat/presentation/widgets/gradient_avator.dart';

class UserTile extends StatelessWidget {
  final String name;
  final bool isOnline;
  final String subtitle;
  final VoidCallback onTap;

  const UserTile({
    super.key,
    required this.name,
    required this.isOnline,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isOnline ? const Color(0xFFF3F6FF) : Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            GradientAvatar(
              initial: name[0],
              isOnline: isOnline,
              start: Colors.blue,
              end: Colors.purple,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
