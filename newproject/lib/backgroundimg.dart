import 'package:flutter/material.dart';

class project3 extends StatelessWidget {
  const project3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height:double.infinity ,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('qwe.jpg'),fit: BoxFit.fill),
         // border: Border.all(),
          //borderRadius: BorderRadius.circular(50),
        ),
        child:
        Column(
          children: [
            Center(
              child: Container(//this container is used for top image
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage('qwe.jpg')),
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(120),
                ),
              ),
            ),
             Row(
          children: [
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage('qwe.jpg')),
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: AssetImage('qwe.jpg')),
                        border: Border.all(),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage('qwe.jpg')),
                          border: Border.all(),
                          borderRadius: BorderRadius.circular(60),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage('qwe.jpg')),
                            border: Border.all(),
                            borderRadius: BorderRadius.circular(60),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage('qwe.jpg')),
                                border: Border.all(),
                                // borderRadius: BorderRadius.circular(60),
                              )
                          ),
                        )
                      ],
                    )
                  ],
                )
              ],
            )
          ],
        ),//first column ends in this line******
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 350,
                width: 350,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage('qwe.jpg')),
                  border: Border.all(),
                ),
                child:
                Column(
                  children: [
                   Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            width: 240,
                            child: TextFormField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                hintText: 'Enter a text',
                              ),
                            ),
                          ),
                        ),
                        ElevatedButton(onPressed: (){}, child: Text("LOGIN")),
                      ],
                    ),
                    Row(
                      children: [
                        Column(
                          children: [
                            Container(
                              height: 120,
                              width: 120,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage('qwe.jpg')),
                                border: Border.all(),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 120,
                                width: 120,
                                decoration: BoxDecoration(
                                  image: DecorationImage(image: AssetImage('qwe.jpg')),
                                  border: Border.all(),
                                ),
                              ),
                            )
                          ],
                        ),
                        Container(
                          height: 200,
                          width: 200,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage('qwe.jpg')),
                            border: Border.all(),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),//se// cond big image ends in this line
          ],
        ),
      ),
    );
  }
}
