import 'package:flutter/material.dart';

class project2 extends StatelessWidget {
  const project2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        // title: Text("GT SOFTWARE",style: TextStyle(fontWeight: FontWeight.bold),),
        title: Center(
          child: Container(
            height: 35,
            width: 35,
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage('qwe.jpg')),
              border: Border.all(),
              borderRadius: BorderRadius.circular(90),
            ),
          ),
        ),
        leading: Icon(Icons.menu),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.search),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.notifications),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.camera),
          ),
        ],
      ),//appbar ends in this line
      //*******body starts from here entire column**************
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Container(
                  height: 200,
                  width: 200,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage('qwe.jpg')),
                    border: Border.all(),
                  ),
                ),
                Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 75,
                          width: 75,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage('qwe.jpg')),
                          ),
                        ),
                        Container(
                          height: 75,
                          width: 75,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage('qwe.jpg')),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: AssetImage('qwe.jpg')),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
          //********second line starts from here **********
          Row(
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 75,
                        width: 75,
                        decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage('qwe.jpg')),
                         // border: Border.all(),
                        ),
                      ),//1st container
                      Container(
                        height: 75,
                        width: 75,
                        decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage('qwe.jpg')),
                         // border: Border.all(),
                        ),
                      )//2nd container
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        height: 75,
                        width: 75,
                        decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage('qwe.jpg')),
                          //border: Border.all(),
                        ),
                      ),//3rd container
                      Container(
                        height: 75,
                        width: 75,
                        decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage('qwe.jpg')),
                          //border: Border.all(),
                        ),
                      )//4th container
                    ],
                  ),

                ],
              ),
              Container(
                 height: 200,
                width: 200,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage('qwe.jpg')),
                ),
              )
            ],
          )
        ],//****children ends in this line******
      ),//*****column ends in this line*****
    );//****scaffold ends in this line*****
  }
}
