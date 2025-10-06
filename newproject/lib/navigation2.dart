import 'package:flutter/material.dart';

class navig2 extends StatefulWidget {
  const navig2({super.key});

  @override
  State<navig2> createState() => _navig2State();
}

class _navig2State extends State<navig2> {
  int _values=0;
  final scree=[
    Text("SUCCESSFULL"),
    _navig2State(),
   ];
 void funcn(values){
   setState(() {
    _values=values;
   });
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //body: scree[_values],
      bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home),label: "HOME"),
            //BottomNavigationBarItem(icon: Icon(Icons.barcode_reader),label: "SCANNER"),
            BottomNavigationBarItem(icon: Icon(Icons.person_2_rounded),label: "PROFILE"),
          ],
              currentIndex:_values ,
        onTap: funcn,
      ),
    );
  }
}
