import 'package:flutter/material.dart';

class graAmazonpage extends StatefulWidget {
  const graAmazonpage({super.key});

  @override
  State<graAmazonpage> createState() => _graAmazonpageState();
}

class _graAmazonpageState extends State<graAmazonpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.search),
            suffixIcon: Icon(Icons.camera),
            border: OutlineInputBorder(),
            hintText: "Search or ask a question"
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.qr_code_scanner),
          )
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [
                Colors.blue,
                Colors.black12,
                Colors.blueGrey
              ],
          )
        ),
      ),
    );
  }
}
