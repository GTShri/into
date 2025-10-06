import 'package:flutter/material.dart';

class amazonImage extends StatefulWidget {
  const amazonImage({super.key});

  @override
  State<amazonImage> createState() => _amazonImageState();
}

class _amazonImageState extends State<amazonImage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('amazon.jpg'),fit: BoxFit.fill)
        ),
      ),
    );
  }
}
