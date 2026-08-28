import 'package:flutter/material.dart';
import '../widgets/custom_info.dart';
import '../screens/detail_screen.dart'; // Import the screen for the post details

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // Notification 1
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: 'Sassa Gurl',
                  avatarUrl:
                      'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
                  postContent: 'SLAYYYY.',
                  date: 'March 5',
                  imageUrl: '',
                  numLikes: 500,
                  numComments: 32,
                ),
              ),
            );
          },
          child: CustomInformation(
            name: 'Sassa Gurl',
            post: 'SLAYYYY.',
            description: 'added you as a friend',
            avatarUrl:
                'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
          ),
        ),
        
        // Notification 2
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: 'Cheska Salazar',
                  avatarUrl:
                      'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
                  postContent: 'Jet2Holiday ✈️💕',
                  date: 'March 11',
                  imageUrl:
                      'https://flyingketchup.ph/wp-content/uploads/2021/10/2021_1017_13513200-2048x1365.jpg',
                  numLikes: 777,
                  numComments: 13,
                ),
              ),
            );
          },
          child: CustomInformation(
            name: 'Cheska Salazar',
            post: 'Jet2Holiday',
            description: 'liked your post',
            avatarUrl:
                'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
          ),
        ),

        // Notification 3
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: 'Kween Yasmin',
                  avatarUrl:
                      'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
                  postContent: 'selos selos selos',
                  date: 'December 8',
                  imageUrl: '',
                  numLikes: 129,
                  numComments: 44,
                ),
              ),
            );
          },
          child: CustomInformation(
            name: 'Kween Yasmin',
            post: 'selos selos selos',
            description: 'commented "Trueee 😂"',
            avatarUrl:
                'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
          ),
        ),

        // Notification 4
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: 'JR Porras',
                  avatarUrl:
                      'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
                  postContent: 'Lebron James',
                  date: 'December 29',
                  imageUrl: '',
                  numLikes: 111,
                  numComments: 0,
                ),
              ),
            );
          },
          child: CustomInformation(
            name: 'JR Porras',
            post: 'Lebron James',
            description: 'shared a video with you',
            avatarUrl:
                'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
          ),
        ),

        // Notification 5
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: 'Nia Brielle',
                  avatarUrl:
                      'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
                  postContent: 'Cravings Satisfied 😋',
                  date: 'December 8',
                  imageUrl: '',
                  numLikes: 11,
                  numComments: 9,
                ),
              ),
            );
          },
          child: CustomInformation(
            name: 'Nia Brielle',
            post: 'Cravings Satisfied',
            description: 'mentioned you in a story',
            avatarUrl:
                'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
          ),
        ),

        // Notification 6
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: 'France Sotelo',
                  avatarUrl:
                      'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
                  postContent: 'Pokemon Go 🎮',
                  date: 'July 6',
                  imageUrl: '',
                  numLikes: 300,
                  numComments: 1000,
                ),
              ),
            );
          },
          child: CustomInformation(
            name: 'France Sotelo',
            post: 'Pokemon Go',
            description: 'is now friends with you',
            avatarUrl:
                'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
          ),
        ),

        // Notification 7
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: 'Cindy Surla',
                  avatarUrl:
                      'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
                  postContent: 'Tiktok Influencer',
                  date: 'January 21',
                  imageUrl: '',
                  numLikes: 700,
                  numComments: 50,
                ),
              ),
            );
          },
          child: CustomInformation(
            name: 'Cindy Surla',
            post: 'Tiktok Influencer',
            description: 'tagged you in a post',
            avatarUrl:
                'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
          ),
        ),

        // Notification 8
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: 'Christopher Salazar',
                  avatarUrl:
                      'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
                  postContent: 'NBA 🏀',
                  date: 'October 5',
                  imageUrl: '',
                  numLikes: 121,
                  numComments: 69,
                ),
              ),
            );
          },
          child: CustomInformation(
            name: 'Christopher Salazar',
            post: 'NBA 🏀',
            description: 'sent you a friend request',
            avatarUrl:
                'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
          ),
        ),

        // Notification 9
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: 'Marie Prado',
                  avatarUrl:
                      'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
                  postContent: 'Valentines Day ❤️',
                  date: 'February 14',
                  imageUrl: '',
                  numLikes: 70,
                  numComments: 100,
                ),
              ),
            );
          },
          child: CustomInformation(
            name: 'Marie Prado',
            post: 'Valentines Day ❤️',
            description: 'reacted ❤️ to your post',
            avatarUrl:
                'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
          ),
        ),

        // Notification 10
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: 'Mocryn Prado',
                  avatarUrl:
                      'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
                  postContent: 'Year of the Snake 🐍',
                  date: 'October 10',
                  imageUrl: '',
                  numLikes: 22,
                  numComments: 10,
                ),
              ),
            );
          },
          child: CustomInformation(
            name: 'Mocryn Prado',
            post: 'Year of the Snake 🐍',
            description: 'commented "Lucky year 🐍"',
            avatarUrl:
                'https://th.bing.com/th/id/OIP.ASa6TJxOeVQcScLGX438FgHaHa',
          ),
        ),
      ],
    );
  }
}
