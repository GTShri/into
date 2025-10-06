import 'package:flutter/material.dart';
import 'package:newproject/InstagramPage.dart';
import 'package:newproject/amazondemo.dart';
import 'package:newproject/demo.dart';
import 'package:newproject/flip1.dart';
import 'package:newproject/spotifyAmzon.dart';
import 'package:newproject/spotifyPage.dart';

class projects1 extends StatefulWidget {
  const projects1({super.key});

  @override
  State<projects1> createState() => _projects1State();
}

class _projects1State extends State<projects1> {
  int values=0;
  final screens=[
    //spotAmazon(),
    phonepage1(),
    instagram(),
    spotifyPages1()
  ];
  void navi(value){
    setState(() {
      values=value;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[values],
      bottomNavigationBar: BottomNavigationBar(
          items: [
            //BottomNavigationBarItem(icon: Icon(Icons.accessibility_rounded,color: Colors.black87,size: 39,),label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.category_sharp,color: Colors.black87,size: 32,),label: "Categories"),
            BottomNavigationBarItem(icon: Icon(Icons.account_circle,color: Colors.black87,size: 35,),label: "Account"),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart,color: Colors.black87,size: 35,),label: "Cart"),
          ],
        currentIndex: values,
        onTap: navi,
      ),
    );
  }
}
