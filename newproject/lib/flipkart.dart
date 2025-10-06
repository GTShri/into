import 'package:flutter/material.dart';

class flip extends StatefulWidget {
  const flip({super.key});

  @override
  State<flip> createState() => _flipState();
}

class _flipState extends State<flip> {

  final key=GlobalKey<FormState>();
  TextEditingController phoneNumber=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        leading: Icon(Icons.cancel),
        title: Text("Flipkart",style: TextStyle(fontWeight: FontWeight.bold),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: key,
          child: Column(
            children: [
              Text("Log in for the best experience",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17),),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Enter your phone number to continue"),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.vertical(),
                    ),
                    hintText: "Enter a phone number",
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(onPressed: (){}, child: Text("LOGIN")),
              )
            ],
          ),
        ),
      ),
    );
  }
}
