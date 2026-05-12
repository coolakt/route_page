import 'dart:async';

import 'package:flutter/material.dart';
import 'package:route_page/introPage.dart';
import 'package:route_page/sharedPref.dart';

class Splashscreen extends StatelessWidget {
  const Splashscreen({super.key});

  @override
  Widget build(BuildContext context) {
    Timer(Duration(seconds: 4), (){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> SharedPref()));
    } );
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white
          ),
          child: Center(
            child: FlutterLogo(size: 70,),
          ),
        ),
      ),
    );
  }
}
