import 'package:flutter/material.dart';
import 'pages/ACC_page.dart';
import 'pages/ADDRESS_page.dart';
import 'pages/GRC_page.dart';
import 'pages/COURSE_page.dart';
import 'pages/BA_page.dart';

class MainNavigationPage extends StatefulWidget {
  @override
  _MainNavigationPageState createState() => _MainNavigationPageState();
}
class _MainNavigationPageState extends State {
  int _selectedIndex = 2;
  PageController _pageController = PageController(initialPage: 2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: [
          AboutPage(),
          ProjectPage(),
          HomePage(),
          GallerPage(),
          ContactPage(),
        ],
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        elevation: 8.0,
        backgroundColor: Colors.white,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'GRC'),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'COURSE'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'ADDRESS'),
          BottomNavigationBarItem(icon: Icon(Icons.photo_library), label: 'BA'),
          BottomNavigationBarItem(icon: Icon(Icons.contact_mail), label: 'ACC'),
        ],
      ),
    );
  }
  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

}
