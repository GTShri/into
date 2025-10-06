import 'package:flutter/material.dart';

class instagram extends StatefulWidget {
  const instagram({super.key});

  @override
  State<instagram> createState() => _instagramState();
}

class _instagramState extends State<instagram> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: Icon(Icons.arrow_back_ios),
          title: Row(
            children: [
              Text("galattadotcom",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 24),),
              //Icon(Icons.check_rounded)
            ],
          ),
          actions: [
            Icon(Icons.notifications_on_sharp),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.more_horiz_outlined),
            )
          ],
        ),
        backgroundColor: Colors.white70,
        body: NestedScrollView(
            headerSliverBuilder: (BuildContext,bool){
              return [
                SliverAppBar(
                  expandedHeight: 370,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Container(
                                height: 100,
                                width: 100,
                                decoration: BoxDecoration(
                                  image: DecorationImage(image: AssetImage('galata.jpeg'),fit: BoxFit.fill),
                                  borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(right: 110.0),
                                        child: Text("Galatta Media",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17),),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          children: [
                                            Text("93.5k",style: TextStyle(fontWeight: FontWeight.bold),),
                                            Text("posts",style: TextStyle(fontWeight: FontWeight.bold),)
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 30,),
                                      Column(
                                        children: [
                                          Text("2.9 M",style: TextStyle(fontWeight: FontWeight.bold),),
                                          Text("followers",style: TextStyle(fontWeight: FontWeight.bold),)
                                        ],
                                      ),
                                      SizedBox(width: 30,),
                                      Column(
                                        children: [
                                          Text("666",style: TextStyle(fontWeight: FontWeight.bold),),
                                          Text("following",style: TextStyle(fontWeight: FontWeight.bold),)
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Text(" India's leading digital media company..",style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),)
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.insert_link),
                            InkWell(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("www.galatta.com",style: TextStyle(fontSize: 15,color: Colors.blueAccent,fontWeight: FontWeight.bold),),
                              ),
                              onTap: () => ("www.galatta.com"),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.add_alert),
                            SizedBox(width: 6,),
                            Text("Galattadotcom",style: TextStyle(fontWeight: FontWeight.bold,decoration: TextDecoration.underline),),
                            SizedBox(width: 20,),
                            Icon(Icons.chat),
                            SizedBox(width: 6,),
                            Text("Galatta Media",style: TextStyle(fontWeight: FontWeight.bold,decoration: TextDecoration.underline),)
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              OutlinedButton(onPressed: (){
                                showModalBottomSheet(
                                    context: context,
                                    builder: (BuildContext){
                                      return Container(
                                        height: 400,
                                        child: Column(
                                          children: [
                                            ListTile(
                                              title: Center(child: Text("galattadotcom",style: TextStyle(fontWeight: FontWeight.bold),)),
                                            ),
                                            Divider(
                                              thickness: 0.5,
                                            ),
                                            ListTile(
                                              leading: Text("Add to Close Friends List",style: TextStyle(fontSize: 14),),
                                              trailing: Icon(Icons.stars_sharp),
                                            ),
                                            Divider(
                                              thickness: 0.5,
                                            ),
                                            ListTile(
                                              leading: Text("Add to Favourites",style: TextStyle(fontSize: 14),),
                                              trailing: Icon(Icons.star_border),
                                            ),
                                            Divider(
                                              thickness: 0.5,
                                            ),
                                            ListTile(
                                              leading: Text("Mute",style: TextStyle(fontSize: 14),),
                                              trailing: Icon(Icons.arrow_forward_ios_sharp),
                                            ),
                                            Divider(
                                              thickness: 0.5,
                                            ),
                                            ListTile(
                                              leading: Text("Restrict",style: TextStyle(fontSize: 14),),
                                              trailing: Icon(Icons.arrow_forward_ios_outlined),
                                            ),
                                            Divider(
                                              thickness: 0.5,
                                            ),
                                            ListTile(
                                              leading: Text("Unfollow",style: TextStyle(fontSize: 14),),
                                            ),
                                          ],
                                        ),
                                      );
                                    }
                                );
                              }, child: Text("Following",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: OutlinedButton(onPressed: (){}, child: Text("Message",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)),
                              ),
                              OutlinedButton(onPressed: (){}, child: Text("Subscribe",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),))
                              // Padding(
                              //   padding: const EdgeInsets.all(8.0),
                              //   child: ElevatedButton(onPressed: (){}, child: Text("Subscribe",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)),
                              // ),
                              //ElevatedButton(onPressed: (){}, child: Icon(Icons.add_circle_outline))
                            ],
                          ),
                        ),
                        //Divider(),
                        SizedBox(
                          height: 80,
                          child: ListView.builder(scrollDirection: Axis.horizontal,
                              itemCount: list.length,
                              itemBuilder: (BuildContext ,int indexes){
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Container(
                                        height: 40,
                                        width: 40,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(image: AssetImage(list[indexes].images),fit: BoxFit.fill),
                                          borderRadius: BorderRadius.circular(50)
                                        ),
                                      ),Text(list[indexes].text)
                                      // Padding(
                                      //   padding: const EdgeInsets.all(8.0),
                                      //   child: Text(list[indexes].text),
                                      // )
                                    ],
                                  ),
                                );
                              }
                          ),
                        ),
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
                  ),
                )
              ];
            }, 
            body: TabBarView(children: [
              Container(
                child: SizedBox(
                  height: 100,
                  child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3
                      ),
                    itemBuilder: (BuildContext Context,int index){
                        return Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage('vijay.jpeg'))
                          ),
                        );
                    },
                  ),
                ),
              ),
              Container(color: Colors.grey,),
              Container(color: Colors.yellow,),
              Container(color: Colors.red,),
            ])

        ),
      ),
    );
  }
}
class modelss{
  String?images;
  String?text;
  modelss(this.images,this.text);
}
List list=datas.map((e)=>modelss(e['images'],e['text'])).toList();
var datas=[
  {"images":"assets/galata.jpeg","text":"Awards..."},
  {"images":"assets/galata.jpeg","text":"Awards..."},
  {"images":"assets/galata.jpeg","text":"Awards..."},
  {"images":"assets/galata.jpeg","text":"Vaada vaada..."},
  {"images":"assets/galata.jpeg","text":"Hukum..."},
  {"images":"assets/galata.jpeg","text":"Adharu Adharu..."},
  {"images":"assets/galata.jpeg","text":"Powerhouse..."},
  {"images":"assets/galata.jpeg","text":"Bang Bang..."},
  {"images":"assets/galata.jpeg","text":"Nerupu da..."}
];