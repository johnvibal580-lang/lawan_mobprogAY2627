import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';
import '../widgets/custom_font.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const List<_HomeTab> _tabs = [
    _HomeTab(
      title: 'Facebook',
      label: 'Home',
      icon: Icons.home,
      page: NewsFeedScreen(),
    ),
    _HomeTab(
      title: 'Notifications',
      label: 'Notifications',
      icon: Icons.notifications,
      page: NotificationScreen(),
    ),
    _HomeTab(
      title: 'Cyrus John Lawan',
      label: 'Cyrus John Lawan',
      icon: Icons.person,
      page: ProfileScreen(),
    ),
  ];

  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shadowColor: AppColors.border,
        elevation: 2,
        title: CustomFont(
          text: _tabs[_selectedIndex].title,
          fontSize: ScreenUtil().setSp(25),
          color: AppColors.primary,
          fontFamily: 'Klavika',
        ),
      ),
      body: PageView(
        controller: _pageController,
        children: _tabs.map((tab) => tab.page).toList(growable: false),
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: false, //selected item
        showUnselectedLabels: false, //unselected item
        onTap: _onTappedBar,
        items: _tabs
            .map(
              (tab) => BottomNavigationBarItem(
                icon: Icon(tab.icon),
                label: tab.label,
              ),
            )
            .toList(growable: false),
        selectedItemColor: AppColors.primary,
        currentIndex: _selectedIndex,
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}

class _HomeTab {
  const _HomeTab({
    required this.title,
    required this.label,
    required this.icon,
    required this.page,
  });

  final String title;
  final String label;
  final IconData icon;
  final Widget page;
}
