import 'package:flutter/material.dart';
import 'post_video_player.dart';

class PostTile extends StatelessWidget {
  // 1. Define variables for dynamic content
  final String name;
  final String handle;
  final String time;
  final String content;
  final String avatarUrl;
  final String videoUrl;

  const PostTile({
    super.key,
    required this.name,
    required this.handle,
    required this.time,
    required this.content,
    required this.avatarUrl,
    required this.videoUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dynamic Avatar
          CircleAvatar(
            radius: 24,
            backgroundImage: NetworkImage(avatarUrl),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dynamic Header (Name @Handle · Time)
                Row(
                  children: [
                    Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text("$handle · $time",
                        style: const TextStyle(color: Colors.grey),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // Dynamic Post Text
                Text(
                  content,
                  style: const TextStyle(color: Colors.white, fontSize: 15),
                ),
                const SizedBox(height: 10),

                // Dynamic Video
                PostVideoPlayer(videoUrl: videoUrl),

                const SizedBox(height: 15),

                // 2. Engagement Icons Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildIcon(Icons.chat_bubble_outline, "12"),
                    _buildIcon(Icons.repeat, "5"),
                    _buildIcon(Icons.favorite_border, "84"),
                    _buildIcon(Icons.share_outlined, ""),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // Helper method to keep icon code clean
  Widget _buildIcon(IconData icon, String count) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey, size: 18),
        const SizedBox(width: 4),
        Text(count, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}