import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class MyBottomNavigation extends StatelessWidget {
  void Function(int)? onTabChange;

  MyBottomNavigation({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 30),
      decoration: BoxDecoration(
        color: Colors.blueGrey,
      ),
      child: GNav(
        color: Colors.white,
        activeColor: Colors.blueGrey[500],
        tabBackgroundColor: Colors.white,
        tabBorderRadius: 40,
        gap: 8,
        tabMargin: EdgeInsets.symmetric(horizontal: 5),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        mainAxisAlignment: MainAxisAlignment.center,
        onTabChange: (value) =>onTabChange!(value),
        tabs: [
          GButton(icon: Icons.home, text: "Главная",),
          GButton(icon: Icons.add_business_outlined, text: "АЗС",),
          GButton(icon: Icons.map_outlined, text: "Карта",),
          GButton(icon: Icons.qr_code, text: "Бонусы"),
        ]
      ),
    );
  }
}