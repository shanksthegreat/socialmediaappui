import 'package:flutter/material.dart';
import '../widgets/message_tile.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Messages", style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings_outlined, color: Colors.white)),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search Direct Messages",
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.grey[900],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          // Messages List
          Expanded(
            child: ListView(
              children: const [
                MessageTile(
                  name: "Roronoa Zoro",
                  username: "piratehunter",
                  message: "Luffy, where are you? I'm lost again.",
                  time: "2m",
                  avatar: "https://i.pinimg.com/originals/ae/c4/a2/aec4a2267f8b9e67a554a9d7b4b39b34.jpg",
                ),
                MessageTile(
                  name: "Nami",
                  username: "navigator_nami",
                  message: "Don't spend all our berries on meat!",
                  time: "1h",
                  avatar: "https://placeholder.com/nami",
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.blue,
        child: const Icon(Icons.mail_outline, color: Colors.white),
      ),
    );
  }
}