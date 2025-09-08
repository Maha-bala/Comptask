import 'package:flutter/material.dart';
import 'package:task/Adlogin.dart';
import 'package:task/Home.dart';
import 'package:task/profilepage.dart';



class Bottom extends StatefulWidget {
  const Bottom({super.key});

  @override
  State<Bottom> createState() => _BottomState();
}

class _BottomState extends State<Bottom> {

  int _index=0;

  final bot=[
    Home(),
    Profilepage(),
    AdLogin()
  ];

  void navi(index)
  {
    setState(() {
      _index=index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: bot[_index],
      bottomNavigationBar: BottomNavigationBar(
        items: [BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.admin_panel_settings),label: "Admin")

        ],
        currentIndex: _index,
        onTap: navi,
      ),

    );
  }
}
