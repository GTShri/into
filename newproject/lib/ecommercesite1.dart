import 'package:flutter/material.dart';
import 'package:newproject/ecommercesite.dart';
import 'package:newproject/ecommercesite2.dart';

class site2 extends StatefulWidget {
  const site2({super.key});

  @override
  State<site2> createState() => _site2State();
}

class _site2State extends State<site2> {
  int indexValue=0;
  final page=[
    Text("Working successfully"),
    site3(),
  ];
  void function(a){
    setState(() {
      indexValue=a;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: page[indexValue],
      bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.person),label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.person_add),label: "Account")
          ],
        currentIndex: indexValue,
        onTap: function,
      ),
    );
  }
}
