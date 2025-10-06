import 'package:flutter/material.dart';

class spotAmazon extends StatefulWidget {
  const spotAmazon({super.key});

  @override
  State<spotAmazon> createState() => _spotAmazonState();
}

class _spotAmazonState extends State<spotAmazon> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black12,
      //extendBodyBehindAppBar: true,
      body: NestedScrollView(
          headerSliverBuilder: (BuildContext,bool)
          {
            return [
              SliverAppBar(
                //leading: Icon(Icons.arrow_back_ios),
                pinned: true,
                //backgroundColor: Colors.blue,
                expandedHeight: 450,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text("Mass Intros"),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                          colors: [
                            Colors.red,
                            Colors.grey,
                            Colors.black26
                          ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight
                      )
                    ),
                    child: Column(
                      children: [
                       Padding(
                         padding: const EdgeInsets.all(8.0),
                         child: TextFormField(
                           decoration: InputDecoration(
                             prefixIcon: Icon(Icons.search),
                             border: OutlineInputBorder(
                               borderRadius: BorderRadius.circular(15)
                             ),
                             hintText: 'Find on this page'
                           ),
                         ),
                       ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 200,
                            width: 250,
                            decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage('spotify.jpg'),fit: BoxFit.fill)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Mass Intros",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.red,fontSize: 29),),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: RichText(
                                text: TextSpan(
                                  style: TextStyle(fontSize: 14),
                                  children: const <TextSpan>[
                                    TextSpan(text: 'Pakka intros of'),
                                    TextSpan(text: ' Rajini songs!!',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.yellow)),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: RichText(
                                text: TextSpan(
                                  style: TextStyle(fontSize: 14),
                                  children: const <TextSpan>[
                                    TextSpan(text: 'Cover :'),
                                    TextSpan(text: ' Jailer',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.yellow)),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 30,
                                width: 40,
                                decoration: BoxDecoration(
                                  image: DecorationImage(image: AssetImage('spotify.jpg'),fit: BoxFit.fill),
                                  //border: Border.all(),
                                  borderRadius: BorderRadius.circular(15)
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: RichText(
                                text: TextSpan(
                                  style: TextStyle(fontSize: 17),
                                  children: const <TextSpan>[
                                    TextSpan(text: 'made for ',style: TextStyle(fontSize: 15)),
                                    TextSpan(text: ' Karthikeyan S',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.red)),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                    image: DecorationImage(image: AssetImage('dummy.jpg'),fit: BoxFit.fill),
                                    borderRadius: BorderRadius.vertical(),border: Border.all()
                                ),
                              ),
                            ),
                            Icon(Icons.add_circle_outline_sharp),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Icon(Icons.arrow_circle_down),
                            ),
                            Icon(Icons.more_horiz_sharp),
                            SizedBox(width: 150,),
                            Row(
                                  children: [
                                    Icon(Icons.shuffle),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Icon(Icons.play_circle_sharp),
                                    )
                                  ],
                                ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ];
          },
          body:ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: list.length,
              itemBuilder: (BuildContext context,int index){
                return ListTile(
                  leading:SizedBox(
                      height: 60,
                      width: 70,
                      child: Image.asset(list[index].images,fit: BoxFit.fill,)),
                  title: Center(child: Text(list[index].text)),
                  subtitle: Center(child: Text("Anirudh")),
                  trailing: Icon(Icons.more_vert),
                );
              }
          ),
      ),
      // appBar: AppBar(
      //   //title: Text("Mass Intros"),
      //   leading: Icon(Icons.arrow_back_ios_rounded),
      //   backgroundColor: Colors.red[100],
      // ),
    );
  }
}
class model{
  String?images;
  String?text;
  model(this.images,this.text);
}
List list=datas.map((e)=>model(e['images'],e['text'])).toList();
var datas=[
  {"images":"assets/spotify.jpg","text":"Alaporan tamizhan"},
  {"images":"assets/nature.jpg","text":"Porkanda singam"},
  {"images":"assets/vijay.jpeg","text":"Venam macha"},
  {"images":"assets/nature.jpg","text":"Vaada vaada"},
  {"images":"assets/phone2.jpg","text":"Hukum"},
  {"images":"assets/nature.jpg","text":"Adharu Adharu"},
  {"images":"assets/phone1.jpg","text":"Powerhouse"},
  {"images":"assets/phone3.jpg","text":"Bang Bang"},
  {"images":"assets/nature.jpg","text":"Nerupu da"},
  {"images":"assets/phone3.jpg","text":"Aluma doluma"},
  {"images":"assets/amazon.jpg","text":"Yethi Yethi"},
  {"images":"assets/phone.jpg","text":"Kutti Pulim"},
  {"images":"assets/phone1.jpg","text":"Porkanda singam"},
  {"images":"assets/phone3.jpg","text":"Sonapareye"}
];