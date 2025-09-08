import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:task/Bottom.dart';
import 'login.dart';

class Screem extends StatefulWidget {
  const Screem({super.key});

  @override
  State<Screem> createState() => _ScreemState();
}

class _ScreemState extends State<Screem> {

  var user=FirebaseAuth.instance.currentUser;
  @override
  void initState() {

    Future.delayed(Duration(seconds: 3),(){
      if(user != null)
      {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Bottom()));
      }else
      {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));
      }
    });


    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage("assets/splash.jpeg"),fit: BoxFit.fill)
        ),
      ),
    );
  }
}
