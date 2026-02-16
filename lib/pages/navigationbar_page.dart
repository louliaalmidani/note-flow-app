import 'package:flutter/material.dart';
import 'package:light_bottom_navigation_bar/light_bottom_navigation_bar.dart';
import 'package:untitled9/pages/goals_page.dart';
import 'package:untitled9/pages/home_page.dart';
import 'package:untitled9/pages/profile_page.dart';


class CustomNavBar extends StatefulWidget {
  const CustomNavBar({super.key});

  @override
  State<CustomNavBar> createState() => _CustomNavBarState();
}

class _CustomNavBarState extends State<CustomNavBar> {
  final List<Widget> screensList = [
    const HomePage(),
    const GoalsPage(),
    const ProfilePage(),
  ];
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screensList[index],
      bottomNavigationBar: LightBottomNavigationBar(
        backgroundColor: Color(0xFFBF360C),
        // Color(0xFFe65c00),
        elevation: 5,
        height: 100,
        items: makeNavItems(),
        currentIndex: index,
        onSelected: (index) {
          setState(() {
            this.index = index;
          });
        },
      ),
    );
  }
}

List<LightBottomNavigationBarItem> makeNavItems() {
  return [
    const LightBottomNavigationBarItem(
      unSelectedIcon: Icons.home_outlined,
      selectedIcon: Icons.home_outlined,
      size: 35,
      backgroundShadowColor: Color(0xFFF7E9CC),
      borderBottomColor: Color(0xFFF7E9CC),
      borderBottomWidth: 4,
      splashColor: Color(0xFFF7E9CC),
      selectedIconColor: Color(0xFFF7E9CC),
      unSelectedIconColor: Color(0xFFF7E9CC),
    ),
    const LightBottomNavigationBarItem(
      unSelectedIcon: Icons.star_border_outlined,
      selectedIcon: Icons.star_border_outlined,
      size: 35,
      backgroundShadowColor: Color(0xFFF7E9CC),
      borderBottomColor: Color(0xFFF7E9CC),
      borderBottomWidth: 4,
      splashColor: Color(0xFFF7E9CC),
      selectedIconColor: Color(0xFFF7E9CC),
      unSelectedIconColor: Color(0xFFF7E9CC),
    ),
    const LightBottomNavigationBarItem(
      unSelectedIcon: Icons.person_outline,
      selectedIcon: Icons.person_outline,
      size: 35,
      backgroundShadowColor: Color(0xFFF7E9CC),
      borderBottomColor: Color(0xFFF7E9CC),
      borderBottomWidth: 4,
      splashColor: Color(0xFFF7E9CC),
      selectedIconColor: Color(0xFFF7E9CC),
      unSelectedIconColor: Color(0xFFF7E9CC),
    ),
  ];
}
