import 'package:flutter/material.dart';
import 'package:newproject/amzonPro.dart';
import 'package:newproject/demo.dart';
import 'package:newproject/ecommercesite4.dart';
import 'package:newproject/flip1.dart';
import 'package:newproject/loginandvalid2.dart';

class navighationbar extends StatefulWidget {
  const navighationbar({super.key});

  @override
  State<navighationbar> createState() => _navighationbarState();
}

class _navighationbarState extends State<navighationbar> {
int value=0;

final emptyScreen=[
  amzonproject(),
  phonepage1(),
  mainscreen3(),
];
  void tap(i)
  {
    setState(() {
      value = i;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:emptyScreen[value],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: "Account"),
          BottomNavigationBarItem(icon: Icon(Icons.more),label: "More"),
        ],
        currentIndex: value,
        onTap: tap,
      ),

    );
  }
}
