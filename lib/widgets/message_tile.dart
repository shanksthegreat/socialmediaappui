import 'package:flutter/material.dart';

class MessageTile extends StatelessWidget {
  final String name;
  final String username;
  final String message;
  final String time;
  final String avatar;

  const MessageTile({
    super.key,
    required this.name,
    required this.username,
    required this.message,
    required this.time,
    required this.avatar
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 25,
        backgroundImage: NetworkImage(avatar),
      ),
      title: Row(
        children: [
          Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(width: 5),
          Text("@$username", style: const TextStyle(color: Colors.grey, fontSize: 14)),
          const Spacer(),
          Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
      subtitle: Text(
        message,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: Colors.grey),
      ),
    );
  }
}