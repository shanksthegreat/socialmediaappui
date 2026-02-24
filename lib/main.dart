import 'package:flutter/material.dart';
import 'widgets/profile_info.dart';
import 'widgets/post_tile.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MainScaffold(),
  ));
}

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeFeedScreen(),
    const Center(child: Text("Search", style: TextStyle(color: Colors.white))),
    const NotificationsScreen(), // UPDATED: Replaced Center with real UI
    const MessagesScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none), activeIcon: Icon(Icons.notifications), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.mail_outline), activeIcon: Icon(Icons.mail), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: ''),
        ],
      ),
    );
  }
}

// --- HOME FEED ---
class HomeFeedScreen extends StatelessWidget {
  const HomeFeedScreen({super.key});

  final List<Map<String, String>> friendPosts = const [
    {
      "name": "Roronoa Zoro",
      "handle": "@moss_head",
      "time": "2m",
      "content": "I tried to find the Home Screen but I ended up in the Settings. Again.",
      "avatar": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQivxS_Jr_sR8vv1SyAfqZsMNmFQKqN2L2q6Q&s",
      "video": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"
    },
    {
      "name": "Nami",
      "handle": "@cat_burglar",
      "time": "15m",
      "content": "Weather forecast: High chance of gold and berries today! 💰⛈️",
      "avatar": "https://static.wikia.nocookie.net/fairypirates/images/d/dd/Nami.png/revision/latest?cb=20161022095010",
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
        centerTitle: true,
        title: const Icon(Icons.anchor, color: Colors.blue, size: 30),
        leading: const Padding(
          padding: EdgeInsets.all(10.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage('https://static0.cbrimages.com/wordpress/wp-content/uploads/2025/01/custom-image-of-luffy-from-one-piece.png?w=1600&h=900&fit=crop'),
          ),
        ),
      ),
      body: ListView.separated(
        itemCount: friendPosts.length,
        separatorBuilder: (context, index) => const Divider(color: Colors.white12),
        itemBuilder: (context, index) {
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
    );
  }
}

// --- NEW NOTIFICATIONS SCREEN ---
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Notifications", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        elevation: 0,
      ),
      body: ListView.separated(
        itemCount: 4,
        separatorBuilder: (context, index) => const Divider(color: Colors.white10),
        itemBuilder: (context, index) {
          return const NotificationTile();
        },
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  const NotificationTile({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.favorite, color: Colors.pink, size: 28),
      title: RichText(
        text: const TextSpan(
          style: TextStyle(color: Colors.white, fontSize: 14),
          children: [
            TextSpan(text: "Nami ", style: TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: "liked your post about the Grand Line."),
          ],
        ),
      ),
      subtitle: const Text("2m ago", style: TextStyle(color: Colors.grey)),
    );
  }
}

// --- MESSAGES SCREEN ---
class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text("Messages", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.settings_outlined, color: Colors.white), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: [
                _buildActiveCircle("Zoro", 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQivxS_Jr_sR8vv1SyAfqZsMNmFQKqN2L2q6Q&s'),
                _buildActiveCircle("Nami", 'https://static.wikia.nocookie.net/fairypirates/images/d/dd/Nami.png/revision/latest?cb=20161022095010'),
                _buildActiveCircle("Sanji", 'https://static0.cbrimages.com/wordpress/wp-content/uploads/2025/01/one-piece-log_fish-man-island-saga-still-sanji-cropped.jpeg?q=49&fit=crop&w=825&dpr=2'),
                _buildActiveCircle("Chopper", 'https://static0.gamerantimages.com/wordpress/wp-content/uploads/2025/06/one-piece-chopper-s-best-moments-in-the-show.jpg?w=1600&h=1600&fit=crop'),
                _buildActiveCircle("Robin", 'https://static0.cbrimages.com/wordpress/wp-content/uploads/2024/09/nico-robin-and-poneglyph.jpg'),
              ],
            ),
          ),
          const Divider(color: Colors.white10, height: 1),
          Expanded(
            child: ListView(
              children: [
                _buildMessageTile("Roronoa Zoro", "@moss_head", "Luffy, I'm lost on the wrong screen again.", "2m"),
                _buildMessageTile("Nami", "@cat_burglar", "Don't spend all our money on meat!!", "1h"),
                _buildMessageTile("Sanji", "@black_leg", "The feast is ready, Captain!", "3h"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveCircle(String name, String imgUrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.blue,
            child: CircleAvatar(
              radius: 28,
              backgroundImage: NetworkImage(imgUrl),
            ),
          ),
          const SizedBox(height: 4),
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildMessageTile(String name, String handle, String msg, String time) {
    return ListTile(
      leading: const CircleAvatar(
        radius: 25,
        backgroundColor: Colors.grey,
        child: Icon(Icons.person, color: Colors.white),
      ),
      title: Row(
        children: [
          Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(width: 4),
          Text(handle, style: const TextStyle(color: Colors.grey, fontSize: 14)),
          const Spacer(),
          Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
      subtitle: Text(msg, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.grey)),
    );
  }
}

// --- PROFILE SCREEN ---
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: DefaultTabController(
        length: 4,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              const SliverAppBar(
                backgroundColor: Colors.black,
                pinned: true,
                elevation: 0,
                centerTitle: false,
                title: Text("Monkey D. Luffy",
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              const SliverToBoxAdapter(child: ProfileInfo()),
              SliverPersistentHeader(
                pinned: true,
                delegate: _StickyTabBarDelegate(
                  const TabBar(
                    isScrollable: true,
                    indicatorColor: Colors.blue,
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.grey,
                    tabs: [
                      Tab(text: "Posts"),
                      Tab(text: "Posts & replies"),
                      Tab(text: "Media"),
                      Tab(text: "Likes"),
                    ],
                  ),
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              ListView.builder(
                itemCount: 5,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) => const PostTile(
                  name: "Monkey D. Luffy",
                  handle: "@strawhat_luffy",
                  time: "5m",
                  content: "Check out this move I've been working on! Gear... FIFTH! ⚡🍖",
                  avatarUrl: 'https://miro.medium.com/0*j7sVnq-dE0XWdS12.jpeg',
                  videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
                ),
              ),
              const Center(child: Text("Replies", style: TextStyle(color: Colors.white))),
              const Center(child: Text("Media", style: TextStyle(color: Colors.white))),
              const Center(child: Text("Likes", style: TextStyle(color: Colors.white))),
            ],
          ),
        ),
      ),
    );
  }
}

class _StickyTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  _StickyTabBarDelegate(this.tabBar);
  @override double get minExtent => tabBar.preferredSize.height;
  @override double get maxExtent => tabBar.preferredSize.height;
  @override Widget build(context, shrinkOffset, overlapsContent) => Container(color: Colors.black, child: tabBar);
  @override bool shouldRebuild(_StickyTabBarDelegate oldDelegate) => false;
}