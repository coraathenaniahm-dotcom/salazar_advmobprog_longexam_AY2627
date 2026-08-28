import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/constants.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_dialogs.dart';
import '../providers/theme_provider.dart';
import '../models/post.dart';
import '../services/post_service.dart';

class ProfileScreen extends StatefulWidget {
  final String? userName;
  final int userId;
  final ThemeProvider themeProvider;

  const ProfileScreen({
    super.key,
    this.userName,
    this.userId = 1,
    required this.themeProvider,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final String profileImage =
      "https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1";

  final String coverPhoto =
      "https://images.esquiremag.ph/esquiremagph/images/2022/06/27/Sassa-Esquire-000.jpeg";

  String aboutText =
      "Easily stressed, but still pretty. It was the chaos that made her beautiful.";

  bool expanded = false;
  late Future<List<Post>> _postsFuture;

  @override
  void initState() {
    super.initState();
    _postsFuture = PostService().getPostsByUser(widget.userId);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: Column(
          children: [
            // 🔝 HEADER
            SingleChildScrollView(
              child: Column(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: 200,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: CachedNetworkImageProvider(coverPhoto),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: -50,
                        left: 20,
                        child: Stack(
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundImage: CachedNetworkImageProvider(profileImage),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: CircleAvatar(
                                radius: 15,
                                backgroundColor: Colors.grey[300],
                                child: const Icon(Icons.camera_alt, size: 16),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 55),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.userName ?? "Cheska Salazar",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "21.1k followers · 8 following",
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      CustomButton(buttonName: "Follow", onPressed: () {}),
                      const SizedBox(width: 10),
                      CustomButton(
                        buttonName: "Message",
                        buttonType: "outlined",
                        onPressed: () {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  TabBar(
                    indicatorColor: FB_DARK_PRIMARY,
                    tabs: const [
                      Tab(text: "Posts"),
                      Tab(text: "About"),
                      Tab(text: "Photos"),
                    ],
                  ),
                ],
              ),
            ),

            // 🔽 TABS
            Expanded(
              child: TabBarView(
                children: [
                  FutureBuilder<List<Post>>(
                    // Show posts made by the logged-in user.
                    future: _postsFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return const Center(child: Text('Unable to load posts'));
                      }
                      final posts = snapshot.data ?? const <Post>[];
                      if (posts.isEmpty) {
                        return const Center(child: Text('No posts yet'));
                      }
                      return ListView(
                        children: posts.map((post) => PostCard(
                          userName: widget.userName ?? 'User ${post.userId}',
                          avatarPath: profileImage,
                          postContent: post.title.isEmpty
                              ? post.body
                              : '${post.title}\n${post.body}',
                          date: post.createdAt,
                          numLikes: post.likes,
                          numComments: post.comments,
                          showImage: false,
                        )).toList(),
                      );
                    },
                  ),

                  // 🌸 ABOUT TAB
                  ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      _roundedSection(
                        title: "About",
                        trailing: IconButton(
                          icon: Icon(Icons.edit,
                              color: FB_DARK_PRIMARY, size: 20),
                          onPressed: _editAbout,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              aboutText,
                              maxLines: expanded ? null : 2,
                              overflow: expanded
                                  ? TextOverflow.visible
                                  : TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontSize: 14, height: 1.4),
                            ),
                            const SizedBox(height: 6),
                            GestureDetector(
                              onTap: () =>
                                  setState(() => expanded = !expanded),
                              child: Text(
                                expanded ? "See less" : "See more",
                                style: TextStyle(
                                  color: FB_SECONDARY,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      _roundedSection(
                        title: "Details",
                        child: Column(
                          children: [
                            _aboutRow(Icons.work_outline, "Student / Developer"),
                            _aboutRow(Icons.school_outlined,
                                "BSIT – Mobile Web Applications"),
                            _aboutRow(Icons.location_on_outlined,
                                "Bulacan, Philippines"),
                            _aboutRow(Icons.calendar_today_outlined,
                                "Joined January 2024"),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Cheska Salazar's photos",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 12),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: photoUrls.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8,
                          ),
                          itemBuilder: (_, i) => GestureDetector(
                            onTap: () {
                              customShowImageDialog(context, imageUrl: photoUrls[i]);
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: CachedNetworkImage(
                                imageUrl: photoUrls[i],
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  color: Colors.grey[300],
                                  child: const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  color: Colors.grey[300],
                                  child: const Center(
                                    child: Icon(Icons.broken_image, color: Colors.grey),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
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

  Widget _roundedSection({
    required String title,
    Widget? trailing,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: FB_LIGHT_PRIMARY.withOpacity(.35),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              const Spacer(),
              if (trailing != null) trailing,
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  void _editAbout() {
    final controller = TextEditingController(text: aboutText);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit About"),
        content: TextField(
          controller: controller,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: "Write something about yourself…",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: FB_PRIMARY,
            ),
            onPressed: () {
              setState(() => aboutText = controller.text.trim());
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  Widget _aboutRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, size: 20, color: FB_DARK_PRIMARY),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

}

final List<String> photoUrls = [
  "https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa",
  "https://th.bing.com/th/id/OIP.G5zv2ioX_H3_xx-Y4Ygn3QHaG5",
  "https://th.bing.com/th/id/OIP.1EPoh92St46wejRAi0XPhAAAAA",
  "https://th.bing.com/th/id/OIP.VqOB3Nbt7t1uqEKlu3u7zQHaHa?w=159&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3",
  "https://th.bing.com/th/id/OIP.hQ3D3CjOUyjgTYUdrZEVWwHaFz",
  "https://th.bing.com/th/id/OIP.ruu6VAFecDT9txOxCJCKfQAAAA",
  "https://th.bing.com/th/id/OIP.J0CWX9Laeg4_PjetyvfNnwAAAA?w=180&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3",
  "https://tse2.mm.bing.net/th/id/OIP.BCOXojqV2FwWC0AN-Z3GqgAAAA?rs=1&pid=ImgDetMain&o=7&rm=3",
];