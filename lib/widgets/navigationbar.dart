import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/favscreen.dart';
import 'package:flutter_application_1/screens/notificationsscreen.dart';
import 'package:flutter_application_1/screens/productscreen.dart';
import 'package:flutter_application_1/screens/setting_screen.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int selectedIndex = 0;
  final List<Widget> _screens = [
    ProductsScreen(),
    FavScreen(),
    SettingScreen(),
    NotificationsScreen(),
  ];
  List<bool> isPressed = [true, false, false, false];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.teal,
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            isPressed = [false, false, false, false];
            selectedIndex = index;
            isPressed[index] = !isPressed[index];
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
              color: isPressed[0] ? Color(0xffC67C4E) : Colors.grey,
              size: 40,
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.favorite,
              color: isPressed[1] ? Color(0xffC67C4E) : Colors.grey,
              size: 40,
            ),
            label: "Fav",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.settings,
              color: isPressed[2] ? Color(0xffC67C4E) : Colors.grey,
              size: 40,
            ),
            label: "page3",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.notifications,
              color: isPressed[3] ? Color(0xffC67C4E) : Colors.grey,
              size: 40,
            ),
            label: "notifications",
          ),
        ],
      ),
    );
  }
}
