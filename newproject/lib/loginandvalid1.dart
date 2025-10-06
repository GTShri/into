import 'package:flutter/material.dart';
import 'package:newproject/loginandvalid2.dart';

class mainscreen2 extends StatefulWidget {
  const mainscreen2({super.key});

  @override
  State<mainscreen2> createState() => _mainscreen2State();
}

class _mainscreen2State extends State<mainscreen2> {
  int _Value=0;
  final screen=[
    Text("SUCCESSFULLY DONE",style: TextStyle(fontWeight: FontWeight.bold),),
    mainscreen3()
  ];
  void tapButton(a){
    setState(() {
      _Value= a;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screen[_Value],
      bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home_filled),label: "HOMe"),
            BottomNavigationBarItem(icon: Icon(Icons.report),label: "REPORT")
            //BottomNavigationBarItem(icon: Icon(Icons.person_add))
          ],
              currentIndex: _Value,
        onTap: tapButton,
      ),
    );
  }
}
