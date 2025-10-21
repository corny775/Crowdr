import 'package:crowdr/pages/Order.dart';
import 'package:crowdr/pages/profile.dart';
import 'package:flutter/material.dart';
import 'package:crowdr/pages/home.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  late List<Widget> pages;

  late Home HomePage;
  late Order order;
  late Profile profile;
  int currentTabIndex = 0;

  @override
  void initState() {
    HomePage = Home();
    order = Order();
    profile = Profile();
    pages = [HomePage, order, profile];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        height: 65,
        backgroundColor: Color(0x000d0d0d),
        color: Colors.white,
        animationDuration: Duration(milliseconds: 500),
        onTap: (int index) {
          setState(() {
            currentTabIndex = index;
          });
        },
        items: [
          Icon(
            Icons.home_outlined, 
            color: Colors.black,
            ),
             Icon(
              Icons.bookmark_border_outlined, 
              color: Colors.black
              ),
               Icon(
                Icons.person_outlined, 
                color: Colors.black
                )
            ],
      ),
      body: pages[currentTabIndex],
    );
  }
}
