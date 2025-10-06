import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class amazonproject extends StatefulWidget {
  const amazonproject({super.key});

  @override
  State<amazonproject> createState() => _amazonprojectState();
}

class _amazonprojectState extends State<amazonproject> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyanAccent,
        title: TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.search),
            suffixIcon: SizedBox(
              width: 60,
              child: Row(
                children: [
                  Icon(Icons.mic),
                  Icon(Icons.qr_code_scanner),
                ],
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(35)
            ),
            hintText: 'Search or ask a question',
          ),
        ),
      ),
      body: Column(
        children: [
          Container(height: 50,
            color: Colors.cyan,
            child: TextFormField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.add_location),
                hintText: 'Delivery to this address',suffixIcon: Icon(Icons.arrow_drop_down),
              ),
            ),
          ),
          SizedBox(
            height: 120,
            child: ListView.builder(
                scrollDirection: Axis.horizontal,
                  itemCount: 6,
                  itemBuilder: (BuildContext context, int index){
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Container(
                          height: 70,
                          width: 70,
                          color: Colors.white,
                          child:
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage("qwe.jpg"),
                              ),
                            ),
                          ),
                        ),
                        ),
                           Text("asdgjfj"),
                      ],
                    ),
                  );
                },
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
                autoPlayInterval: Duration(seconds: 3),
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                autoPlayCurve: Curves.fastOutSlowIn,
                enlargeCenterPage: true,
                enlargeFactor: 0.3,
                // onPageChanged: callbackFunction,
                scrollDirection: Axis.horizontal,
              ),
              itemCount: 15,
              itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) {
                return Container(
                  width: 300,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage('qwe.jpg'),fit: BoxFit.fill),
                    border: Border.all()
                  ),
                  //color: Colors.red,
                  //child: Text(itemIndex.toString()),
                );
              }

          )
        ],
      ),
    );
  }
}


