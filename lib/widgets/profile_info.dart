import 'package:flutter/material.dart';

class ProfileInfo extends StatelessWidget {
  const ProfileInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. AVATAR AND BUTTONS ROW
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center, // Aligned to center since there's no banner overlap
            children: [
              // THE AVATAR: Removed Transform.translate
              Container(
                padding: const EdgeInsets.all(2), // Border ring
                decoration: const BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
                child: const CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage('https://miro.medium.com/0*j7sVnq-dE0XWdS12.jpeg'),
                ),
              ),

              // THE ACTION BUTTONS
              Row(
                children: [
                  _buildCircleIcon(Icons.more_horiz),
                  const SizedBox(width: 8),
                  _buildCircleIcon(Icons.mail_outline),
                  const SizedBox(width: 8),
                  _buildCircleIcon(Icons.notifications_none),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                    ),
                    child: const Text("Following", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),

          // 2. NAME AND HANDLE
          const Text(
              "Monkey D. Luffy 👑",
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)
          ),
          const Text(
              "@strawhat_luffy",
              style: TextStyle(color: Colors.grey, fontSize: 16)
          ),

          const SizedBox(height: 12),

          // 3. BIO
          const Text(
            "I'm gonna be the King of the Pirates! 🍖 Meat lover. Captain of the Straw Hat Crew.",
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),

          const SizedBox(height: 12),

          // 4. LOCATION AND JOIN DATE
          Row(
            children: [
              const Icon(Icons.location_on_outlined, color: Colors.grey, size: 18),
              const SizedBox(width: 4),
              const Text("Grand Line", style: TextStyle(color: Colors.grey)),
              const SizedBox(width: 15),
              const Icon(Icons.calendar_today_outlined, color: Colors.grey, size: 16),
              const SizedBox(width: 4),
              const Text("Joined Oct 2020", style: TextStyle(color: Colors.grey)),
            ],
          ),

          const SizedBox(height: 12),

          // 5. FOLLOWERS STATS
          Row(
            children: [
              const Text("10", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              const Text(" Following", style: TextStyle(color: Colors.grey)),
              const SizedBox(width: 15),
              const Text("5.6B", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              const Text(" Followers", style: TextStyle(color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildCircleIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade800),
      ),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }
}