import 'package:flutter/material.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';

import '../Home/home_page.dart';
import '../Search/search_page.dart';

class NavScreen extends StatefulWidget {
  const NavScreen({super.key});

  @override
  State<NavScreen> createState() => _NavScreenState();
}

class _NavScreenState extends State<NavScreen> {
  int currIndex = 0;

  final List<Widget> screens = [
    HomePage(),
    SearchPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currIndex],

      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.white,
        height: 60,
        color: const Color(0xff001F3F),
        buttonBackgroundColor: Colors.amber,

        items: const [
          CurvedNavigationBarItem(
            child: Icon(
              Icons.home,
              size: 30,
              color: Colors.white,
            ),
            label: 'Home',
          ),

          CurvedNavigationBarItem(
            child: Icon(
              Icons.search,
              size: 30,
              color: Colors.white,
            ),
            label: 'Search',
          ),
        ],

        index: currIndex,

        onTap: (index) {
          setState(() {
            currIndex = index;
          });
        },
      ),
    );
  }
}