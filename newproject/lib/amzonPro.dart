import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class amzonproject extends StatefulWidget {
  const amzonproject({super.key});

  @override
  State<amzonproject> createState() => _amzonprojectState();
}

class _amzonprojectState extends State<amzonproject> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.search),
            suffixIcon: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: 50,
                child: Row(
                  children: [
                    Icon(Icons.qr_code_scanner),
                    Icon(Icons.mic),
                  ],
                ),
              ),
            ),
            border: OutlineInputBorder(),
            hintText: 'Search or ask a question',
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 40,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.blueGrey
              ),
              child:Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Icon(Icons.location_on),
                    Text("Deliver to this address",style: TextStyle(fontWeight: FontWeight.bold),),
                  ],
                ),
              ),
            ),
             SizedBox(
               height: 130,
               child: ListView.builder(
                 scrollDirection: Axis.horizontal,
                   itemCount: 10,
                   itemBuilder: (BuildContext context, int index){
                   return Padding(
                     padding: const EdgeInsets.all(8.0),
                     child: Column(
                       children: [
                         Container(
                           height: 70,
                           width: 70,
                           decoration: BoxDecoration(
                             //color: Colors.brown,
                             border: Border.all(),
                             image: DecorationImage(image: AssetImage('qwe.jpg')),
                           ),
                         ),Text("amazon")
                       ],
                     ),
                   );
                 }
               ),
             ),
            SizedBox(
              child: CarouselSlider.builder(
                  options: CarouselOptions(
                    height: 250,
                    aspectRatio: 16/9,
                    viewportFraction: 1,
                    initialPage: 0,
                    enableInfiniteScroll: true,
                    reverse: false,
                    autoPlay: true,
                    autoPlayInterval: Duration(seconds: 3),
                    autoPlayAnimationDuration: Duration(milliseconds: 800),
                    autoPlayCurve: Curves.fastOutSlowIn,
                    enlargeCenterPage: true,
                    enlargeFactor: 0.3,
                    //onPageChanged: callbackFunction,
                    scrollDirection: Axis.horizontal,
                  ),
                itemCount: 10,
                itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex){
                    return Column(
                      children: [
                        Container(
                          height: 200,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage('qwe.jpg'),fit: BoxFit.fill),
                            border: Border.all(),
                            //borderRadius: BorderRadius.circular(35)
                          ),
                        ),
                      ],
                    );
                },
              ),
            ),

            Row(
              children: [
                Text("Recommended deals for you",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17),),
              ],
            ),

            SizedBox(
              //width: 200,
              height: 480,
              child: GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                  //shrinkWrap: true,
                primary: false,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                   crossAxisSpacing: 10,
                    //mainAxisSpacing: 10,
                    childAspectRatio: .75,
                  ),
                itemCount: 4,
                itemBuilder: (BuildContext context, int itemIndex){
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Container(
                          height: 200,
                          width: 200,
                          decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage('qwe.jpg')),
                           // border: Border.all()
                          ),
                        ),
                        Text("amazon")
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      )
    );
  }
}
/*            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage('qwe.jpg'))
              ),
            )*/
