import 'package:flutter/material.dart';
import 'package:newproject/ecommercesite.dart';

class site3 extends StatefulWidget {
  const site3({super.key});

  @override
  State<site3> createState() => _site3State();
}

class _site3State extends State<site3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(30)
          ),
        ),
        backgroundColor: Colors.blueGrey,
        leading: Icon(Icons.arrow_left),
        title: Row(
          children: [
            Text("Menu"),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.home),
          ),
        ],
      ), 
      body:Column(
        children: [
          Card(
            child: ListTile(
              title: Text("Account",style: TextStyle(fontWeight: FontWeight.bold),),
              trailing: Icon(Icons.arrow_circle_right),
              leading: Icon(Icons.person),
            ),
          ),
          Card(
            child: ListTile(
              title: Text("Notifications",style: TextStyle(fontWeight: FontWeight.bold),),
              trailing: Icon(Icons.arrow_circle_right),
              leading: Icon(Icons.messenger_sharp),
            ),
          ),
          Card(
            child: ListTile(
              title: Text("Account details",style: TextStyle(fontWeight: FontWeight.bold),),
              trailing: Icon(Icons.arrow_circle_right),
              leading: Icon(Icons.person_add),
            ),
          ),
          Card(
            child: ListTile(
              title: Text("Amazon Pay Later",style: TextStyle(fontWeight: FontWeight.bold),),
              trailing: Icon(Icons.arrow_circle_right),
              leading: Icon(Icons.comment_bank),
            ),
          ),
          Card(
            child: ListTile(
              title: Text("Help",style: TextStyle(fontWeight: FontWeight.bold),),
              trailing: Icon(Icons.arrow_circle_right),
              leading: Icon(Icons.help_center),
            ),
          ),
          Card(
            child: ListTile(
              title: Text("Refer a friend",style: TextStyle(fontWeight: FontWeight.bold),),
              trailing: Icon(Icons.arrow_circle_right),
              leading: Icon(Icons.person_add),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => const site1(),
                ),
              );
            }, child: Text("LOGOUT")),
          )
        ],
      ),
    );
  }
}
