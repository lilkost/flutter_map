import 'package:flutter_application_2/pages/about_page.dart';
import 'package:flutter_application_2/pages/map_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_2/components/myBottomNavigation.dart';
import 'package:flutter_application_2/pages/home_page.dart';
import 'package:flutter_application_2/pages/qr_page.dart';
import 'package:flutter_application_2/pages/scan_page.dart';
import 'package:flutter_application_2/pages/test_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPage();
}

class _MainPage extends State<MainPage> {
  int _selectIndex = 0; // начальное значение

    IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'home': return Icons.home;
      case 'add_business_outlined': return Icons.add_business_outlined;
      case 'map_outlined': return Icons.map_outlined;
      default: return Icons.error;
    }
  }


  void navigationBottom(int index) {
    print(index);
    setState(() {
      _selectIndex = index;
    });
  }

  final List<Widget> _pages = [HomePage(), AboutPage(), MapPage(), QRpage(), CameraPickerScreen(), TestPage()];
  final List<List<String>> _pagesName = [
    ["Магазин", "home"], 
    ["АЗС", "add_business_outlined"], 
    ["Карта", "map_outlined"],
    ["Бонусная страница", "bolt"],
    ["Cканировать", "camera"],
    ["test", "home"],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu, color: Colors.white),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
      ),
      bottomNavigationBar: MyBottomNavigation(
        onTabChange: (index) => navigationBottom(index),
      ),
      body: _pages[_selectIndex],
      drawer: Drawer(
        backgroundColor: Colors.blueGrey,
        child: Column(
          children: [
            DrawerHeader(
              child: Icon(
                Icons.shopping_basket_outlined,
                color: Colors.white,
                size: 50,
              ),
            ),
            Text("Тестовое меню", style: TextStyle(color: Colors.white),),
            Expanded(
              child: ListView.builder(
                itemCount: _pagesName.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(_getIcon(_pagesName[index][1]), color: Colors.white,),
                    title: Text(_pagesName[index][0], style: TextStyle(color: Colors.white),),
                    onTap: () {
                      Navigator.pop(context);
                      navigationBottom(index);
                    },
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
