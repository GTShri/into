import 'package:flutter/material.dart';
import 'package:newproject/main.dart';
import 'package:newproject/validatingandNavigation.dart';

class navigToscr2 extends StatefulWidget {
  const navigToscr2({super.key});

  @override
  State<navigToscr2> createState() => _navigToscr2State();
}

class _navigToscr2State extends State<navigToscr2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(30),
          ),
        ),
        backgroundColor: Colors.cyan,
        title: Row(
          children: [
            Text("Menu",style: TextStyle(fontSize:20),),
          ],
        ),
        leading: Icon(Icons.keyboard_arrow_left),
        actions: [
          Icon(Icons.home),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
         // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              elevation: 9,
              child: ListTile(
                title: Text("ATTENDANCE REPORT"),
                leading:Icon(Icons.message) ,
                trailing: Icon(Icons.keyboard_arrow_right),
                titleTextStyle: TextStyle(fontWeight: FontWeight.bold),
              //  tileColor: Colors.grey,
              ),
            ),
            Card(
              elevation: 9,
              child: ListTile(
                title: Text("NOTIFICATIONS"),
                leading:Icon(Icons.notifications) ,
                trailing: Icon(Icons.keyboard_arrow_right),
                titleTextStyle: TextStyle(fontWeight: FontWeight.bold),
                //  tileColor: Colors.grey,
              ),
            ),
            Card(
              elevation: 10,
              child: ListTile(
                title: Text("PAYMENT REPORT"),
                leading: Icon(Icons.report),
                trailing: Icon(Icons.keyboard_arrow_right),
              ),
            ),
            Card(
              elevation: 10,
              child: ListTile(
                title: Text("FEEDBACK"),
                leading: Icon(Icons.feedback),
                trailing: Icon(Icons.keyboard_arrow_right),
              ),
            ),
            Card(
              elevation: 10,
              child: ListTile(
                title: Text("REFER A FRIEND"),
                leading: Icon(Icons.person_2),
                trailing: Icon(Icons.keyboard_arrow_right),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){

               Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const validationNavi(),
                  ),
                );
              }, child: Text("LOGOUT")),
            ),
          ],
        ),
      ),
    );
  }
}
