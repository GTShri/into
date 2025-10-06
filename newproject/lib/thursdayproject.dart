import 'dart:ffi';

import 'package:flutter/material.dart';

class thursproj extends StatelessWidget {
  const thursproj({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('qwe.jpg'),fit: BoxFit.fill),
        ),
        child: Column(
          children: [
            Container(
              height: 250,
              width: 250,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage('qwe.jpg')),
                border: Border.all(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
