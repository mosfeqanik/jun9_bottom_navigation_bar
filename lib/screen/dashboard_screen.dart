import 'package:bottom_navigatiobar/screen/home_screen.dart';
import 'package:bottom_navigatiobar/screen/message_screen.dart';
import 'package:flutter/material.dart';

import 'info_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final screens = [HomeScreen(), MessageScreen(), InfoScreen()];
  int currentIndex =0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index){
          print("$index");
          setState(() {
            currentIndex=index;
          });
        },
        currentIndex: currentIndex,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home,), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.comment), label: "Message"),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "Info"),
        ],
      ),
    );
  }
}
