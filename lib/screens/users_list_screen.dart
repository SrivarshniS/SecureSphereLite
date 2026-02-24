import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../security_provider.dart';
import '../models.dart';

class UsersListScreen extends StatelessWidget {
  const UsersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final security = Provider.of<SecurityProvider>(context);
    final users = security.allUsers;

    return Scaffold(
      appBar: AppBar(title: const Text('IDENTITY DIRECTORY')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: users.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final user = users[index];
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white10),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: user.role == UserRole.admin ? Colors.purple.withOpacity(0.2) : const Color(0xFF00E5FF).withOpacity(0.1),
                  child: Icon(
                    user.role == UserRole.admin ? LucideIcons.shieldAlert : LucideIcons.user,
                    color: user.role == UserRole.admin ? Colors.purpleAccent : const Color(0xFF00E5FF),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      Text(user.email, style: const TextStyle(color: Colors.white38, fontSize: 12)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: user.role == UserRole.admin ? Colors.purple.withOpacity(0.1) : Colors.white10,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    user.role.name.toUpperCase(),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: user.role == UserRole.admin ? Colors.purpleAccent : Colors.white60,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
