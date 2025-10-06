import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

class site4 extends StatefulWidget {
  const site4({super.key});

  @override
  State<site4> createState() => _site4State();
}

class _site4State extends State<site4> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: TextFormField(
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            hintText: "Search or ask a question",prefixIcon:Icon(Icons.search),
            suffixIcon: SizedBox(
              width: 60,
              child: Row(
                children: [
                  Icon(Icons.mic),
                  Icon(Icons.camera),
                ],
              ),
            )
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.qr_code_scanner),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 100,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: lis.length,
                  itemBuilder: (BuildContext context,int index){
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              border: Border.all(),
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                  image: AssetImage(lis[index].image),
                              )
                            ),
                          ),
                          Text(lis[index].text),
                        ],
                      ),
                    );
                  }
              ),
            ),
            CarouselSlider.builder(
              options: CarouselOptions(
                height: 200,
                aspectRatio: 16/9,
                viewportFraction: 0.8,
                initialPage: 0,
                enableInfiniteScroll: true,
                reverse: false,
                autoPlay: true,
                autoPlayInterval: Duration(seconds: 4),
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                autoPlayCurve: Curves.fastOutSlowIn,
                enlargeCenterPage: true,
                enlargeFactor: 0.3,
                //onPageChanged: callbackFunction,
                scrollDirection: Axis.horizontal,
              ),
              itemCount: 8,
              itemBuilder: (BuildContext a,int b,int c){
                return Container(
                  //height: 200,
                  width: 300,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage('nature.jpg'),fit: BoxFit.fill),
                  ),
                );
              },
            ),
            Text("Amazon"),
            DotsIndicator(
              dotsCount: 8,
              position: 0,
              decorator: DotsDecorator(
                  color: Colors.black,
                  activeColor: Colors.deepOrange
              ),
            ),
            SizedBox(
              height: 200,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  itemBuilder: (BuildContext context,int indexes){
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                            border: Border.all(),
                            borderRadius: BorderRadius.circular(26)
                        ),
                      ),
                    );
                  }
              ),
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Deals for you",style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            SizedBox(
              height: 500,
              child: GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.5/2,
                ),
                itemCount: 4,
                itemBuilder: (BuildContext context,int index){
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage('nature.jpg'),fit: BoxFit.fill)
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
        /*child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  SizedBox(
                    width: 300,
                    child: TextFormField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        suffixIcon: SizedBox(
                          width: 60,
                          child: Row(
                            children: [
                              Icon(Icons.mic),
                              Icon(Icons.mic),
                            ],
                          ),
                        ),
                        border: OutlineInputBorder(),
                        hintText: "Search or ask a question"
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  itemBuilder: (BuildContext context,int index){
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            border: Border.all(),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        Text("Grocery"),
                      ],
                    ),
                  );
                }
              ),
            ),
            CarouselSlider.builder(
                options: CarouselOptions(
                  height: 200,
                  aspectRatio: 16/9,
                  viewportFraction: 0.8,
                  initialPage: 0,
                  enableInfiniteScroll: true,
                  reverse: false,
                  autoPlay: true,
                  autoPlayInterval: Duration(seconds: 4),
                  autoPlayAnimationDuration: Duration(milliseconds: 800),
                  autoPlayCurve: Curves.fastOutSlowIn,
                  enlargeCenterPage: true,
                  enlargeFactor: 0.3,
                  //onPageChanged: callbackFunction,
                  scrollDirection: Axis.horizontal,
                ),
              itemCount: 8,
              itemBuilder: (BuildContext a,int b,int c){
                  return Container(
                    //height: 200,
                    width: 300,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage('nature.jpg'),fit: BoxFit.fill),
                    ),
                  );
              },
            ),
            Text("Amazon"),
            DotsIndicator(
                dotsCount: 8,
              position: 0,
              decorator: DotsDecorator(
                color: Colors.black,
                activeColor: Colors.deepOrange
              ),
            ),
           SizedBox(
             height: 200,
             child: ListView.builder(
               scrollDirection: Axis.horizontal,
                 itemCount: 5,
                 itemBuilder: (BuildContext context,int indexes){
                 return Padding(
                   padding: const EdgeInsets.all(8.0),
                   child: Container(
                     height: 100,
                     width: 100,
                     decoration: BoxDecoration(
                       border: Border.all(),
                       borderRadius: BorderRadius.circular(26)
                     ),
                   ),
                 );
               }
             ),
           ),
           Row(
             children: [
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: Text("Deals for you",style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold)),
               ),
             ],
           ),
           SizedBox(
             height: 500,
             child: GridView.builder(
               physics: NeverScrollableScrollPhysics(),
                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                 crossAxisCount: 2,
                 childAspectRatio: 1.5/2,
                 ),
               itemCount: 4,
               itemBuilder: (BuildContext context,int index){
                   return Padding(
                     padding: const EdgeInsets.all(8.0),
                     child: Container(
                       height: 100,
                       width: 100,
                       decoration: BoxDecoration(
                         image: DecorationImage(image: AssetImage('nature.jpg'),fit: BoxFit.fill)
                       ),
                     ),
                   );
               },
             ),
           )
           /* SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  itemBuilder: (BuildContext Context,int indexes){
                  return Container(
                    height: 90,
                    width: 110,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage('nature.jpg'))
                    ),
                  );
                  }
              ),
            )*/
          ],
        ),*/
      ),
    );
  }
}



class Model
{
  String? image;
  String? text;

  Model(this.image,this.text);
}

List lis = data.map((e)=>Model(e['image'], e["text"])).toList();

var data = [
  {"image":"assets/qwe.jpg","text":"hi"},
  {"image":"assets/swiggy.jpeg","text":"hello"},
  {"image":"assets/qwe.jpeg","text":"hi"}
];