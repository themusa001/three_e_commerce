import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

// ignore: must_be_immutable
class MyButtonNavBar extends StatelessWidget {
  void Function(int)? onTabChange;
  MyButtonNavBar({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20),
      child: GNav(
        mainAxisAlignment: MainAxisAlignment.center,
        color: Colors.black,
        activeColor: Colors.blueGrey[700],
        tabActiveBorder: Border.all(color: Colors.white),
        tabBackgroundColor: Colors.blueGrey.shade100,
        tabBorderRadius: 14,
        gap: 8,
        onTabChange: (value) => onTabChange!(value),
        tabs: const [
          GButton(icon: Icons.home, text: 'Shop'),
          GButton(icon: Icons.shopping_bag_outlined, text: 'Cart'),
        ],
      ),
    );
  }
}
