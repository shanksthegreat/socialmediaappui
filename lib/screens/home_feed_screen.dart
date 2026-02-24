import 'package:flutter/material.dart';
import '../widgets/post_tile.dart';

class HomeFeedScreen extends StatelessWidget {
  const HomeFeedScreen({super.key});

  // 1. DATA LIST: Simulated feed data from other friends
  final List<Map<String, String>> friendPosts = const [
    {
      "name": "Roronoa Zoro",
      "handle": "@moss_head",
      "time": "2m",
      "content": "I tried to find the Home Screen but I ended up in the Settings. Again.",
      "avatar": "https://i.pinimg.com/originals/ae/c4/a2/aec4a2267f8b9e67a554a9d7b4b39b34.jpg",
      "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"
    },
    {
      "name": "Nami",
      "handle": "@cat_burglar",
      "time": "15m",
      "content": "Weather forecast: High chance of gold and berries today! 💰⛈️",
      "avatar": "https://i.pinimg.com/originals/91/97/3d/91973d917f9754f7628f2445b2061093.jpg",
      "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"
    },
    {
      "name": "Vinsmoke Sanji",
      "handle": "@black_leg",
      "time": "1h",
      "content": "Just finished preparing a 5-star meal for Nami-swan and Robin-chwan! 😍🥘",
      "avatar": "https://i.pinimg.com/originals/11/4f/2e/114f2e564d556857189196b0521e86a1.jpg",
      "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"
    },
    {
      "name": "Usopp",
      "handle": "@god_usopp",
      "time": "3h",
      "content": "Did I ever tell you guys about the time I fought a giant sea king with one hand?",
      "avatar": "https://i.pinimg.com/originals/5c/24/76/5c24760a9960207a233b860667e41c49.jpg",
      "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: const Padding(
          padding: EdgeInsets.all(10.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage('https://i.pinimg.com/736x/8e/3c/6e/8e3c6e94917f8a7f763f397e508e7b3a.jpg'),
          ),
        ),
        title: const Icon(Icons.anchor, color: Colors.blue, size: 30), // Updated to anchor for Luffy theme
        centerTitle: true,
      ),
      body: ListView.separated(
        itemCount: friendPosts.length,
        separatorBuilder: (context, index) => const Divider(color: Colors.white12, height: 1),
        itemBuilder: (context, index) {
          // 2. MAPPING: Pulling data for the specific friend at this index
          final post = friendPosts[index];

          return PostTile(
            name: post["name"]!,
            handle: post["handle"]!,
            time: post["time"]!,
            content: post["content"]!,
            avatarUrl: post["avatar"]!,
            videoUrl: post["video"]!,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }
}