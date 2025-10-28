//        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),

import 'package:flutter/material.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:flutter_application_1/chatpage.dart';
import 'package:flutter_application_1/homepage.dart';
import 'package:flutter_application_1/profilepage.dart';
import 'package:flutter_application_1/searchpage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "TP2",

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      home: Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _page = 0;
  List<Widget> list = [HomePage(), SearchPage(), ChatPage(), ProfilePage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("TP4"),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: list[_page],

      bottomNavigationBar: CurvedNavigationBar(
        onTap: (value) {
          setState(() {
            _page = value;
          });
        },

        items: [
          CurvedNavigationBarItem(child: Icon(Icons.home), label: "Home"),
          CurvedNavigationBarItem(child: Icon(Icons.search), label: "Search"),
          CurvedNavigationBarItem(child: Icon(Icons.message), label: "Feed"),
          CurvedNavigationBarItem(
            child: Icon(Icons.perm_identity),
            label: "Profil",
          ),
        ],
      ),
    );
  }
}
