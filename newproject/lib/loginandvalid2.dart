import 'package:flutter/material.dart';
import 'package:newproject/30/8/loginandvalid.dart';

class mainscreen3 extends StatefulWidget {
  const mainscreen3({super.key});

  @override
  State<mainscreen3> createState() => _mainscreen3State();
}

class _mainscreen3State extends State<mainscreen3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(30),
            //top: Radius.circular(30)
          ),
        ),
        title: Row(
          children: [
            Text("Menu"),
          ],
        ),
        backgroundColor: Colors.cyanAccent,
        leading: Icon(Icons.arrow_left_sharp),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.home),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(children: [
          Card(
            elevation: 11,
            child: ListTile(
              leading: Icon(Icons.person_2_rounded),
              title: Text("Payment Report"),
              trailing: Icon(Icons.arrow_right),
            ),
          ),
          Card(
            elevation: 11,
            child: ListTile(
              leading: Icon(Icons.notifications),
              title: Text("Notifications"),
              trailing: Icon(Icons.arrow_right),
            ),
          ),
          Card(
            elevation: 11,
            child: ListTile(
              leading: Icon(Icons.feedback),
              title: Text("Feedaback"),
              trailing: Icon(Icons.arrow_right),
            ),
          ),
          Card(
            elevation: 11,
            child: ListTile(
              leading: Icon(Icons.home_outlined),
              title: Text("Leave Request"),
              trailing: Icon(Icons.arrow_right),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => const maninscreen(),
                ),
              );
            }, child: Text("LOGOUT")),
          )
        ],
        ),
      ),
    );
  }
}
