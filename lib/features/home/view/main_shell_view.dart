import 'package:flutter/material.dart';

import '../../discover/view/discover_view.dart';
import '../../favourites/view/favourites_view.dart';
import '../../inbox/view/inbox_view.dart';
import '../../profile/view/profile_view.dart';
import 'home_content_view.dart';
import 'widgets/home_bottom_nav_bar.dart';

/// Main shell view with bottom navigation and IndexedStack for page switching.
class MainShellView extends StatefulWidget {
  const MainShellView({super.key});

  @override
  State<MainShellView> createState() => _MainShellViewState();
}

class _MainShellViewState extends State<MainShellView> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeContentView(),
    DiscoverView(),
    FavouritesView(),
    InboxView(),
    ProfileView(),
  ];

  void _onNavTap(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: HomeBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
