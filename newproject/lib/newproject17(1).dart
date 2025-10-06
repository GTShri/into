import 'package:flutter/material.dart';
import 'package:newproject/amazonimage.dart';
import 'package:newproject/homesecondscreen.dart';

class newProject1 extends StatefulWidget {
  const newProject1({super.key});

  @override
  State<newProject1> createState() => _newProject1State();
}

class _newProject1State extends State<newProject1> {
  int indexes=0;
  final screen=[
    amazonImage(),
    homeSecScreen(),
    Text("suceesful"),
  ];
  void fun(index){
    setState(() {
      indexes=index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screen[indexes],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon:Icon(Icons.person),label: "Account"),
          BottomNavigationBarItem(icon: Icon(Icons.home,),label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.more),label: "More")
        ],
        currentIndex: indexes,
        onTap: fun,
      ),
    );
  }
}
