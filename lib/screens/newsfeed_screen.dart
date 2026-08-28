import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../widgets/post_card.dart';
import '../widgets/constants.dart';
import 'post_detail_screen.dart';

class NewsFeedScreen extends StatelessWidget {
  final String? userName;
  const NewsFeedScreen({super.key, this.userName});

  static const List<Map<String, dynamic>> posts = [
    {
      'userName': 'Maria Santos',
      'postContent': 'bruh',
      'numLikes': 2000,
      'numComments': 150,
      'date': 'October 11',
      'avatarPath': 'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
      'showImage': true,
    },
    {
      'userName': 'Juan Dela Cruz',
      'postContent': 'borgerrrrr',
      'numLikes': 250,
      'numComments': 45,
      'date': 'December 2',
      'avatarPath': 'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
      'showImage': false,
    },
    {
      'userName': 'Rosa Morales',
      'postContent': 'Beautiful sunset at the beach today! 🌅',
      'numLikes': 1500,
      'numComments': 230,
      'date': 'October 15',
      'avatarPath': 'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
      'showImage': true,
    },
    {
      'userName': 'Carlos Reyes',
      'postContent': 'Just finished my new project! Excited to share it soon 💻',
      'numLikes': 890,
      'numComments': 112,
      'date': 'October 13',
      'avatarPath': 'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
      'showImage': false,
    },
    {
      'userName': 'Angela Torres',
      'postContent': 'Coffee and coding - the perfect combination! ☕✨',
      'numLikes': 1200,
      'numComments': 189,
      'date': 'October 12',
      'avatarPath': 'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
      'showImage': true,
    },
    {
      'userName': 'Pedro Garcia',
      'postContent': 'Weekend adventure awaits! 🏕️',
      'numLikes': 756,
      'numComments': 98,
      'date': 'October 10',
      'avatarPath': 'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
      'showImage': false,
    },
    {
      'userName': 'Lisa Fernandez',
      'postContent': 'New years, new goals, new me! 💪',
      'numLikes': 2100,
      'numComments': 267,
      'date': 'October 8',
      'avatarPath': 'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
      'showImage': true,
    },
    {
      'userName': 'Daniel Cruz',
      'postContent': 'Grateful for the people in my life 🙏❤️',
      'numLikes': 1450,
      'numComments': 203,
      'date': 'October 5',
      'avatarPath': 'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
      'showImage': false,
    },
    {
      'userName': 'Alexandra Lopez',
      'postContent': 'Just got back from an amazing vacation! 🌴✈️',
      'numLikes': 1800,
      'numComments': 195,
      'date': 'October 3',
      'avatarPath': 'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
      'showImage': true,
    },
    {
      'userName': 'Miguel Rodriguez',
      'postContent': 'Excited to announce my new job! 🎉',
      'numLikes': 1650,
      'numComments': 218,
      'date': 'October 1',
      'avatarPath': 'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
      'showImage': false,
    },
  ];

  static const List<String> postImageUrls = [
    'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
    'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
    'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
    'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
    'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
    'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
    'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
    'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
    'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
    'https://tse4.mm.bing.net/th/id/OIP.fxcgWODxbtULw9WFufGg7gAAAA?pid=ImgDet&rs=1',
  ];

  @override
  Widget build(BuildContext context) {
    const int postsPerAd = 2;
    final List<dynamic> mixedItems = [];

    for (int i = 0; i < posts.length; i++) {
      mixedItems.add({'post': posts[i], 'imageIndex': i});
      if ((i + 1) % postsPerAd == 0 && i < posts.length - 1) {
        mixedItems.add('advertisement');
      }
    }

    return ListView.builder(
      itemCount: mixedItems.length,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      itemBuilder: (context, index) {
        final item = mixedItems[index];

        if (item == 'advertisement') {
          return const _AdvertisementSection();
        } else {
          final post = item['post'] as Map<String, dynamic>;
          final imageIndex = item['imageIndex'] as int;
          
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PostDetailScreen(
                      postId: (post['id'] as int?) ?? imageIndex + 1,
                      userName: post['userName'],
                      postContent: post['postContent'],
                      numLikes: post['numLikes'],
                      numComments: post['numComments'],
                      date: post['date'],
                      avatarPath: post['avatarPath'] ?? '',
                      showImage: post['showImage'],
                      postImageUrl: post['showImage'] ? postImageUrls[imageIndex] : '',
                    ),
                  ),
                );
              },
              child: PostCard(
                userName: post['userName'],
                postContent: post['postContent'],
                numLikes: post['numLikes'],
                numComments: post['numComments'],
                date: post['date'],
                avatarPath: post['avatarPath'] ?? '',
                showImage: post['showImage'],
                postImageUrl: post['showImage'] ? postImageUrls[imageIndex] : '',
              ),
            ),
          );
        }
      },
    );
  }
}

class _AdvertisementSection extends StatelessWidget {
  const _AdvertisementSection();

  static const List<Map<String, dynamic>> adItems = [
    {
      'imageUrl': 'https://media.istockphoto.com/id/1073455468/photo/view-inside-a-bar-no-people.jpg?s=612x612&w=0&k=20&c=srhxpa6pmgfoYZvLyH6Qj7zu7_yoVYwfr8QyjI7frKw=',
      'title': 'Gourmet Burger Haven',
      'description': 'Best burgers and comfort food in town',
      'brand': 'BurgerBay Restaurant',
      'cta': 'Reserve Now',
    },
    {
      'imageUrl': 'https://www.androidheadlines.com/wp-content/uploads/2025/01/iPhone-17-Air-concept-1420x799.webp',
      'title': 'iPhone 15 Pro',
      'description': 'Latest technology with stunning camera',
      'brand': 'Apple Store',
      'cta': 'Pre-Order',
    },
    {
      'imageUrl': 'https://t4.ftcdn.net/jpg/02/73/55/33/360_F_273553300_sBBxIPpLSn5iC5vC8FwzFh6BJDKvUeaC.jpg',
      'title': 'Premium Makeup Collection',
      'description': 'Professional grade cosmetics for every look',
      'brand': 'GlamBeauty Pro',
      'cta': 'Shop Now',
    },
    {
      'imageUrl': 'https://cms-api-www.smcinema.com/media/wtbm5xwk/dc-free-popcorn_website-header-banner.jpg',
      'title': 'Movie Night Special',
      'description': 'Watch the latest blockbuster films',
      'brand': 'StarCinema',
      'cta': 'Book Tickets',
    },
    {
      'imageUrl': 'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/AN_images/foods-that-cause-food-poisoning-1296x728.jpg?w=1155&h=1528',
      'title': 'Organic Fresh Meals',
      'description': 'Healthy and delicious meal delivery',
      'brand': 'FreshFoodie',
      'cta': 'Order Now',
    },
    {
      'imageUrl': 'https://img.businessoffashion.com/resizer/v2/XQS2445RMVACTAO7JLFEFFLCHE.jpg?auth=9570056b7892d08683a7a17b34a9bdec7612fc8091ee7d8f9e00a06e5d311c8e&width=1440',
      'title': 'Fashion & Style Boutique',
      'description': 'Latest trends and exclusive collections',
      'brand': 'StyleHub',
      'cta': 'Shop Collection',
    },
    {
      'imageUrl': 'https://media.rolex.com/image/upload/q_auto:eco/f_auto/c_limit,w_1920/v1732029610/rolexcom/rolex-retailers/buying-a-rolex/hub/rolex-retailers-buying-a-rolex-hub-buying-a-rolex-watch-cover-m126603-0001_1909ad_004.jpg',
      'title': 'Premium Watch Collection',
      'description': 'Luxury timepieces for every occasion',
      'brand': 'TimeElite',
      'cta': 'View Now',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Advertisement/Promotion',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.0),
            ),
            const SizedBox(height: 12.0),
            SizedBox(
              height: 320,
              child: PageView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: adItems.length,
                itemBuilder: (context, index) {
                  final ad = adItems[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(12.0),
                              topRight: Radius.circular(12.0),
                            ),
                            child: CachedNetworkImage(
                              imageUrl: ad['imageUrl'],
                              fit: BoxFit.cover,
                              height: 180,
                              width: double.infinity,
                              placeholder: (context, url) => Container(
                                color: Colors.grey[300],
                                height: 180,
                                child: const Center(
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                              errorWidget: (context, url, error) => Container(
                                color: Colors.grey[300],
                                height: 180,
                                child: const Center(
                                  child: Icon(Icons.broken_image, color: Colors.grey),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  ad['brand'],
                                  style: const TextStyle(
                                    fontSize: 12.0,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 4.0),
                                Text(
                                  ad['title'],
                                  style: const TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 12.0),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Expanded(
                                      child: Text(
                                        'More Details',
                                        style: TextStyle(
                                          fontSize: 14.0,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12.0),
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => _AdDetailsPage(ad: ad),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        width: 70.0,
                                        height: 50.0,
                                        decoration: BoxDecoration(
                                          color: FB_PRIMARY,
                                          borderRadius: BorderRadius.circular(6.0),
                                        ),
                                        child: const Center(
                                          child: Icon(
                                            Icons.arrow_forward,
                                            size: 20.0,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdDetailsPage extends StatelessWidget {
  final Map<String, dynamic> ad;
  const _AdDetailsPage({required this.ad});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(ad['title']),
        backgroundColor: FB_PRIMARY,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12.0),
                bottomRight: Radius.circular(12.0),
              ),
              child: CachedNetworkImage(
                imageUrl: ad['imageUrl'],
                fit: BoxFit.cover,
                height: 300,
                width: double.infinity,
                placeholder: (context, url) => Container(
                  color: Colors.grey[300],
                  height: 300,
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey[300],
                  height: 300,
                  child: const Center(
                    child: Icon(Icons.broken_image, color: Colors.grey),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ad['brand'],
                    style: const TextStyle(
                      fontSize: 14.0,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    ad['title'],
                    style: const TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12.0),
                  Text(
                    ad['description'],
                    style: const TextStyle(
                      fontSize: 16.0,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24.0),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: FB_PRIMARY,
                        padding: const EdgeInsets.symmetric(vertical: 14.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${ad['cta']} - ${ad['title']}'),
                          ),
                        );
                      },
                      child: Text(
                        ad['cta'].toString().toUpperCase(),
                        style: const TextStyle(
                          fontSize: 14.0,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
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
    );
  }
}