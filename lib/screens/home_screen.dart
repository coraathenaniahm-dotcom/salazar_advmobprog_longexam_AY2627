import 'package:flutter/material.dart';

import '../widgets/constants.dart';
import '../screens/newsfeed_screen.dart';
import '../screens/notification_screen.dart';
import '../screens/profile_screen.dart';
import '../widgets/custom_font.dart';
import '../providers/theme_provider.dart';

class HomeScreen extends StatefulWidget {
  final ThemeProvider themeProvider;

  const HomeScreen({super.key, required this.themeProvider});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  late final PageController _pageController = PageController();
  String _currentUserName = "Cheska Salazar";
  int _currentUserId = 1;

  late List<String> _appBarTitles;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null && args['userName'] != null) {
      _currentUserName = args['userName'];
    }
    if (args != null && args['userId'] is int) {
      _currentUserId = args['userId'] as int;
    }
    _appBarTitles = [
      _currentUserName,
      'Notifications',
      _currentUserName,
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor:
            _selectedIndex == 2 ? FB_DARK_PRIMARY : Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: _selectedIndex == 2 ? Colors.white : null,
        shadowColor: FB_TEXT_COLOR_WHITE,
        elevation: 2,
        title: CustomFont(
          text: _appBarTitles.isNotEmpty
              ? _appBarTitles[_selectedIndex]
              : _currentUserName,
          fontSize: 20,
            color: _selectedIndex == 2
              ? Colors.white
              : Theme.of(context).colorScheme.onSurface,
        ),
        actions: _selectedIndex == 2
            ? [
                IconButton(
                  tooltip: 'Settings',
                  icon: const Icon(Icons.settings),
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/settings',
                      arguments: {'userName': _currentUserName},
                    );
                  },
                ),
              ]
            : null,
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
        children: [
          NewsFeedScreen(userName: _currentUserName),
          const NotificationScreen(),
          ProfileScreen(
            userName: _currentUserName,
            userId: _currentUserId,
            themeProvider: widget.themeProvider,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: FB_PRIMARY,
        onTap: _onTappedBar,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  void _onTappedBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.jumpToPage(index);
  }
}
