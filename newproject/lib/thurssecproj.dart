import 'package:flutter/material.dart';

class screen3 extends StatelessWidget {
  const screen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: Container(
       height: double.infinity,
       width: double.infinity,
       decoration: BoxDecoration(
         image: DecorationImage(image: AssetImage('qwe.jpg'),fit: BoxFit.fill),
       ),
       child:Column(
         children: [
           Container(
             height: 200,
             width: 200,
             decoration: BoxDecoration(),
           )
         ],
       ),
     ),
    );
  }
}
