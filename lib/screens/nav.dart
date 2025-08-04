import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:funix/screens/cart.dart';
import 'package:funix/screens/discover.dart';
import 'package:funix/screens/favourite.dart';
import 'package:funix/screens/home.dart';
import 'package:funix/screens/profile.dart';

class Nav extends StatefulWidget {
  const Nav({super.key});

  @override
  State<Nav> createState() => _NavState();
}

class _NavState extends State<Nav> {
  // selected page
  int selectedpage = 0;
  // list of pages
  List<Widget> pages = [Home(), Discover(), Favourite(), Cart(), Profile()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ui
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedpage,
        onTap: (value) {
          setState(() {
            selectedpage = value;
          });
        },
        backgroundColor: Colors.white,
        unselectedItemColor: Colors.grey,
        selectedItemColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        items: [
          // items
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.home), label: ''),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.search_circle),
            label: '',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.shopping_cart),
            label: '',
          ),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.person), label: ''),
        ],
      ),

      body: pages[selectedpage],
    );
  }
}
