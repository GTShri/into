import 'package:flutter/material.dart';

class updateDelete extends StatefulWidget {
  const updateDelete({super.key});

  @override
  State<updateDelete> createState() => _updateDeleteState();
}

class _updateDeleteState extends State<updateDelete> {
  List <String> values=[];
  TextEditingController updatedelete = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextFormField(controller: updatedelete),
          TextFormField(controller: updatedelete),
          TextFormField(controller: updatedelete),
          TextFormField(controller: updatedelete),
          TextFormField(controller: updatedelete),
          TextFormField(controller: updatedelete)
        ],
      ),
    );
  }
}
