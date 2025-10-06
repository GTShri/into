import 'dart:ui';

import 'package:flutter/material.dart';

class blurproj extends StatelessWidget {
  const blurproj({super.key});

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
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 300,
                width: 300,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage('qwe.jpg')),
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(35)
                ),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(35),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaY: 20,sigmaX: 20),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextFormField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                hintText: 'enter a name'.toUpperCase()
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextFormField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                hintText: 'enter a password'.toUpperCase()
                              ),
                            ),
                          ),
                          ElevatedButton(onPressed: (){}, child: Text("LOGIN"))
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
