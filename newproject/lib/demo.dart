import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

class demo1 extends StatefulWidget {
  const demo1({super.key});

  @override
  State<demo1> createState() => _demo1State();
}

class _demo1State extends State<demo1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_left),
        backgroundColor: Colors.grey,
        title: TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.search),
            suffixIcon: SizedBox(
              width: 50,
              child: Row(
                children: [
                  Icon(Icons.camera_alt_outlined),
                  Icon(Icons.voice_chat)
                ],
              ),
            ),
            border: OutlineInputBorder(),
            hintText: 'Search or ask a question'
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.qr_code_scanner),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 200,
                child: CarouselSlider.builder(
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
                  itemCount: 5,
                  itemBuilder: (BuildContext a,int b,int c){
                       return Container(
                         height: 100,
                         width: 300,
                         decoration: BoxDecoration(
                           image: DecorationImage(image: AssetImage('nature.jpg'),fit: BoxFit.fill)
                         ),
                       );
                  },
                ),
              ),
              DotsIndicator(
                  dotsCount: 5,
                position: 0,
                decorator: DotsDecorator(
                  color: Colors.black,
                  activeColor: Colors.lightGreen
                ),
              ),
              Row(
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage('nature.jpg'),fit: BoxFit.fill),
                      borderRadius: BorderRadius.circular(23),border: Border.all()
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Fastrack watches"),
                  ),
                ],
              ),
              Row(
                children: [
                  Text("Fastrack fastfit analog black dial men's watch"),
                ],
              ),
              Row(
                children: [
                  Text("Colour:  Black",style: TextStyle(fontWeight: FontWeight.bold),),
                ],
              ),
              Divider(),
              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                    itemCount: list.length,
                    itemBuilder: (BuildContext context,int index){
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage(list[index].images),fit: BoxFit.fill),
                            border: Border.all(),
                            borderRadius: BorderRadius.circular(35)
                          ),
                        ),
                      );
                    }
                ),
              ),
              Divider(),
              Row(
                children: [
                  Text("Rs.1,328",style: TextStyle(fontWeight: FontWeight.bold),),
                  Text(" /month(3 months)"),
                ],
              ),
              Row(
                children: [
                  Text("with no cost EMI on your Amazon Pay Later",style: TextStyle(fontSize: 15),)
                ],
              ),
              Row(
                children: [
                  Text("Rs.5095",style: TextStyle(decoration: TextDecoration.lineThrough,fontWeight: FontWeight.bold),),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Inclusive of all taxes"),
                  )
                ],
              ),
              Card(
                elevation: 9,
                child: ListTile(
                  leading: Icon(Icons.percent),
                  title: Text("See all offers & discounts",style: TextStyle(fontWeight: FontWeight.bold),),
                  trailing: Icon(Icons.arrow_right),
                ),
              ),
              Divider(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    RichText(
                      text: TextSpan(
                        text: 'free delivery ',
                        style: TextStyle(fontSize:17),
                        children: const <TextSpan>[
                          TextSpan(text: 'Sunday,14 sept.', style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black)),
                          TextSpan(text: ' Order within 7hrs'),
                        ],
                      ),
                    )
                    //Text("Free delivery Tomorrow,14 September.Order within 50 mins."),
                  ],
                ),
              ),
              Divider(),
              Row(
                children: [
                  Text("Shop with confidence",style: TextStyle(fontWeight: FontWeight.bold),),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
class imageText{
  String?images;
  String?text;
  imageText(this.images,this.text);
}
List list=datas.map((e)=>imageText(e['images'],e["text"])).toList();
var datas=[
  {"images":"assets/nature.jpg","text":"Grocery"},
  {"images":"assets/phone2.jpg","text":"Movies"},
  {"images":"assets/phone1.jpg","text":"rewards"},
  {"images":"assets/phone.jpg","text":"Electronics"},
  {"images":"assets/phone1.jpg","text":"Fashion"},
];