import 'dart:core';

import 'package:flutter/material.dart';

class insta extends StatefulWidget {
  const insta({super.key});

  @override
  State<insta> createState() => _instaState();
}

class _instaState extends State<insta> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          leading: Icon(Icons.arrow_back_ios),
          title: Text("behindwoods_news",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17),),
          actions: [
            SizedBox(
              width: 70,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(Icons.add_alert_sharp),
                  ),
                  Icon(Icons.more_horiz)
                ],
              ),
            )
          ],
        ),
        body: NestedScrollView(
            headerSliverBuilder: (BuildContext,bool){
              return[
                SliverAppBar(
                  expandedHeight: 290,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Container(
                                height: 90,
                                width: 90,
                                decoration: BoxDecoration(
                                  image: DecorationImage(image: AssetImage('behindwoods.jpg'),fit: BoxFit.fill),
                                  border: Border.all(),
                                  borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(right: 70.0),
                                          child: Text("Behindwoods News",style: TextStyle(fontWeight: FontWeight.bold),),
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              children: [
                                                Text("6,919",style: TextStyle(fontWeight: FontWeight.bold),),
                                                Text("posts")
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: 20,),
                                          Column(
                                            children: [
                                              Text("756K",style: TextStyle(fontWeight: FontWeight.bold),),
                                              Text("followers")
                                            ],
                                          ),
                                          SizedBox(width: 20,),
                                          Column(
                                            children: [
                                              Text("3",style: TextStyle(fontWeight: FontWeight.bold),),
                                              Text("following")
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text("Behindwoods News,with a vision to inform.delivers error-free,fast,legitimate and exclusively true news content to the public."),
                                ),

                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: OutlinedButton(onPressed: (){}, child: Text("Following")),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: OutlinedButton(onPressed: (){}, child: Text("Message")),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: OutlinedButton(onPressed: (){}, child: Icon(Icons.person_add_alt_sharp)),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                    bottom: TabBar(
                        tabs: [
                          Icon(Icons.stacked_bar_chart_outlined,size: 30,),
                          Icon(Icons.video_camera_front_sharp,size: 30,),
                          Icon(Icons.person_pin_sharp,size: 30,),
                          Icon(Icons.settings,size: 30,)
                        ]
                    )
                )
              ];
            },
            body: TabBarView(
                children: [
                  Container(
                    height: 50,
                    child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                        ),
                      itemCount: 120,
                      itemBuilder: (BuildContext,int){
                          return Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage('amazon.jpg'),fit: BoxFit.fill),
                              //borderRadius: BorderRadius.all(Radius.zero),
                              border: Border.all(color: Colors.white60)
                            ),
                          );
                      },
                    ),
                  )
                ]
            )
        ),
      ),
    );
  }
}
