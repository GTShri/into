import 'package:flutter/material.dart';

class spotifyscrollpage extends StatefulWidget {
  const spotifyscrollpage({super.key});

  @override
  State<spotifyscrollpage> createState() => _spotifyscrollpageState();
}

class _spotifyscrollpageState extends State<spotifyscrollpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /*body: NestedScrollView(
          headerSliverBuilder: (BuildContext,bool)
          {
            return [
              SliverAppBar(
              backgroundColor: Colors.deepPurple,
              expandedHeight: 300,
              flexibleSpace: FlexibleSpaceBar(),
                title: TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Find on this page'
                  ),
                ),
            )
            ];
          },

      ),*/
      appBar: AppBar(
        leading: Icon(Icons.arrow_circle_left),
        elevation: 10,
      ),
    );
  }
}
