import 'package:flutter/material.dart';
import 'package:route_page/main.dart';

import 'homePage.dart';

class IntroPage extends StatelessWidget {
  //const Intropage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Hii"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          //crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Click on button to move to next page"),
            ElevatedButton(onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => MyHomePage()));
            }, child: Text("Move to next Page"))
          ],
        ),
      ),
    );
  }
}
