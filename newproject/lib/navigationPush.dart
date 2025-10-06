import 'package:flutter/material.dart';
import 'package:newproject/navigatingtoscr2.dart';

class navigatingTOnextScr extends StatefulWidget {
  const navigatingTOnextScr({super.key});

  @override
  State<navigatingTOnextScr> createState() => _navigatingTOnextScrState();
}

class _navigatingTOnextScrState extends State<navigatingTOnextScr> {
  int _value=0;
  final scr=[
    Text("Successful"),
    navigToscr2(),
    navigToscr2(),
  ];
  void tapButton(value){
    setState(() {
      _value = value;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: scr[_value],
      bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home),label: "home"),
            BottomNavigationBarItem(icon: Icon(Icons.search),label: "search"),
            BottomNavigationBarItem(icon: Icon(Icons.report_gmailerrorred),label: "report"),
          ],
        currentIndex: _value,
        onTap: tapButton,
      ),
    );
  }
}
