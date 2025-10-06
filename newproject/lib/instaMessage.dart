import 'package:flutter/material.dart';

class InstaMessagePage extends StatefulWidget {
  const InstaMessagePage({super.key});

  @override
  State<InstaMessagePage> createState() => _InstaMessagePageState();
}

class _InstaMessagePageState extends State<InstaMessagePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back_ios_new_outlined),
        title: Row(
          children: [
            Container(
              height: 35,
              width: 35,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage('galata.jpeg'),fit: BoxFit.fill),
                borderRadius: BorderRadius.circular(50)
              ),
            ),
            SizedBox(
              width: 10,
            ),
            Column(
              children: [
                Text("Galatta Media",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 13),),
                Text("galattadotcom",style: TextStyle(fontSize: 12),)
              ],
            )
          ],
        ),
        actions: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(Icons.call_rounded),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(Icons.video_camera_back),
              )
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Center(
            child: Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage('galata.jpeg'),fit: BoxFit.fill),
                borderRadius: BorderRadius.circular(50)
              ),
            ),
          ),
          Text("Galatta Media",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17),),
          Text("galattadotcom",style: TextStyle(fontSize: 14),),
          Text("3M followers . 94K posts",style: TextStyle(fontSize: 14),),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("You've followed this instagram account since 2023 You both follow rukmini_vasanth and 310 others"),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: OutlinedButton(onPressed: (){}, child: Text("View Profile",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),)),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: OutlinedButton(onPressed: (){}, child: Text("View Community",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),)),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
