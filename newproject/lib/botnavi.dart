import 'package:flutter/material.dart';

import 'blurprojecttrial.dart';

class Botnavi extends StatefulWidget {
  const Botnavi({super.key});

  @override
  State<Botnavi> createState() => _BotnaviState();
}

class _BotnaviState extends State<Botnavi> {


  int _index = 0 ;

  final screen = [
    Text("data"),
    loginpages(),
  ];

  void tap(a)
  {
    setState(() {
      _index = a;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screen[_index],
      bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.search),label: "setting"),
          ],
        currentIndex: _index,
        onTap: tap,
      ),
    );
  }
}


