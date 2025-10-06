import 'package:flutter/material.dart';
import 'package:newproject/EditingController.dart';
import 'package:newproject/InstagramPage.dart';
import 'package:newproject/TaxGST.dart';
import 'package:newproject/amazonClone.dart';
import 'package:newproject/amzonPro.dart';
import 'package:newproject/bmi.dart';
import 'package:newproject/calci.dart';


import 'package:newproject/ecommercesite4.dart';
import 'package:newproject/flip1.dart';
import 'package:newproject/graAmazon.dart';
import 'package:newproject/gradientColor.dart';
import 'package:newproject/homesecondscreen.dart';
import 'package:newproject/instaMessage.dart';
import 'package:newproject/instapageClone.dart';
import 'package:newproject/lists.dart';
import 'package:newproject/navigation1.dart';
import 'package:newproject/newProject.dart';
import 'package:newproject/newproject17(1).dart';
import 'package:newproject/newproject17.dart';
import 'package:newproject/spotifyAmzon.dart';
import 'package:newproject/spotifyPage.dart';
import 'package:newproject/updatedelete.dart';

void main(){
  runApp(ecommerce());
}
class ecommerce extends StatelessWidget {
  const ecommerce({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Listslist(),
    );
  }
}










/*void main(){
  runApp(home());
}
class home extends StatelessWidget {
  const home({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ecomz(),
    );
  }
}*/
