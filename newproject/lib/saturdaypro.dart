import 'package:flutter/material.dart';

class homepage extends StatelessWidget {
  const homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
         title: Center(child: Text("foods".toUpperCase(),style: TextStyle(fontWeight: FontWeight.bold),)),
         backgroundColor: Colors.grey,
         leading:Icon(Icons.menu),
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
             child: Icon(Icons.logout),
           ),
         ],
       ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('qwe.jpg')),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage('qwe.jpg')),
                              border: Border.all(),
                              borderRadius: BorderRadius.circular(45),
                            ),
                          ),//1st container
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 80,
                              width: 80,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage('qwe.jpg')),
                                border: Border.all(),
                              ),
                            ),//2nd container
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage('qwe.jpg')),
                              border: Border.all(),
                            ),
                          ),//3rd container
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 80,
                              width: 80,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage('qwe.jpg')),
                                border: Border.all(),
                                borderRadius: BorderRadius.circular(45),
                              ),
                            ),//4th container
                          )
                        ],
                      )
                    ],
                  ),
                  Container(
                    height: 180,
                    width: 180,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage('qwe.jpg')),
                      border: Border.all(),
                      //borderRadius: BorderRadius.circular(45),
                    ),
                  )
                ],
              ),
              Row(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 380,
                        width: 180,
                        decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage('qwe.jpg')),
                          border: Border.all(),
                          //borderRadius: BorderRadius.circular(45),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage('qwe.jpg')),
                                border: Border.all(),
                               // borderRadius: BorderRadius.circular(45),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 70,
                                width: 70,
                                decoration: BoxDecoration(
                                  image: DecorationImage(image: AssetImage('qwe.jpg')),
                                  border: Border.all(),
                                  borderRadius: BorderRadius.circular(45),
                                ),
                              ),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage('qwe.jpg')),
                                border: Border.all(),
                                borderRadius: BorderRadius.circular(45),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 70,
                                width: 70,
                                decoration: BoxDecoration(
                                  image: DecorationImage(image: AssetImage('qwe.jpg')),
                                  border: Border.all(),
                                  //borderRadius: BorderRadius.circular(45),
                                ),
                              ),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage('qwe.jpg')),
                                border: Border.all(),
                                //borderRadius: BorderRadius.circular(45),
                              ),
                            ),
                            Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage('qwe.jpg')),
                                border: Border.all(),
                                borderRadius: BorderRadius.circular(45),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  )
                  /*Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              height: 160,
                              width: 70,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage('qwe.jpg')),
                                border: Border.all(),
                                //borderRadius: BorderRadius.circular(45),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 160,
                                width: 70,
                                decoration: BoxDecoration(
                                  image: DecorationImage(image: AssetImage('qwe.jpg')),
                                  border: Border.all(),
                                  borderRadius: BorderRadius.circular(45),
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  )*/
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
