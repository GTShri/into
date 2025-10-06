import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';


const List<String> list = <String>['One', 'Two', 'Three', 'Four'];


class phonepage1 extends StatefulWidget {
  const phonepage1({super.key});

  @override
  State<phonepage1> createState() => _phonepage1State();
}

class _phonepage1State extends State<phonepage1> {

  String dropdownValue = list.first;


  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        leading: Icon(Icons.arrow_left),
        title: SizedBox(
          height: 40,
          child: TextFormField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search),
              suffixIcon: SizedBox(
                width: 60,
                child: Row(
                  children: [
                    Icon(Icons.camera),
                    Icon(Icons.mic)
                  ],
                ),
              ),
              border: OutlineInputBorder(),
              hintText: "Search or ask a question"
            ),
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

          DropdownButton<String>(
          value: dropdownValue,
          icon: const Icon(Icons.arrow_downward),
          elevation: 16,
          style: const TextStyle(color: Colors.deepPurple),
          underline: Container(height: 2, color: Colors.deepPurpleAccent),
          onChanged: (String? value) {
            // This is called when the user selects an item.
            setState(() {
              dropdownValue = value!;
            });
          },
          items: list.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(value: value, child: Text(value));
          }).toList(),
        ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CarouselSlider.builder(
                  itemCount: lis1.length,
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
                    //onPageChanged: callbackFunction,
                    scrollDirection: Axis.horizontal,
                  ),
                itemBuilder: (BuildContext a,int b,int c){
                    return Container(
                      height: 200,
                      width: 300,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(lis1[b].image),fit: BoxFit.fill)
                      ),
                    );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 100.0),
                  child: DotsIndicator(
                      dotsCount: 4,
                    position: 0,
                    decorator: DotsDecorator(
                      color: Colors.black,
                      activeColor: Colors.redAccent
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(Icons.favorite),Icon(Icons.share)
                  ],
                ),
              ],
            ),


           /* SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                  itemCount: lis.length,
                  itemBuilder: (BuildContext a,int b){
                    return Container(
                        height: 200,
                        width: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(lis[b].images))
                      ),
                    );
                  }
                ),
            ),*/
            Divider(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage('nature.jpg'),fit: BoxFit.fill),
                          border: Border.all(),
                          borderRadius: BorderRadius.circular(25)
                        ),
                      ),
                      Column(
                        children: [
                          Text("Noise"),
                          Text("Visit the store")
                        ],
                      ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: RatingBar.builder(
                      initialRating: 2,
                      minRating: 1,
                      direction: Axis.horizontal,
                      allowHalfRating: true,
                      itemCount: 5,
                      itemSize: 25,
                      itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                      itemBuilder: (context, _) => Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),
                      onRatingUpdate: (rating) {
                        print(rating);
                      },
                    ),
                  ),
                    ],
                  ),
                ),

        
            /*Column(
              children: [
                Row(
                  children: [
                    RichText(
                      text: TextSpan(
                        text: 'Noise ',
                        style: TextStyle(fontWeight: FontWeight.bold),
                        children: const <TextSpan>[
                          //TextSpan(text: ' visit the store!'),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            )*/
            Divider(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: RichText(
                text: TextSpan(
                  text: 'Noise Airwave Max 5 wireless Over-Ear Headphones with Adaptive Hybrid ANC,HFA Tech,80H Playtime,Dual pairing(Carbon Black) ',
                  style: TextStyle(fontSize: 14),
                  children: const <TextSpan>[
                    TextSpan(text: 'visit the store',style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Amazon's Choice",style: TextStyle(color: Colors.red,fontSize: 18,fontWeight: FontWeight.bold),),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  RichText(
                    text: TextSpan(
                      text: '500+ bought',
                      style: TextStyle(fontWeight: FontWeight.bold),
                      children: const <TextSpan>[
                        TextSpan(text: ' in past month'),
                      ],
                    ),
                  ),
                ],
              ),
            ),Divider(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  RichText(
                    text: TextSpan(
                      text: 'Colour : ',
                      style: TextStyle(fontSize: 15),
                      children: const <TextSpan>[
                        TextSpan(text: 'Carbon black', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 300,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                  itemCount: lis.length,
                  itemBuilder: (BuildContext context,int index){
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Container(
                            height: 260,
                            width: 300,
                            decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage(lis[index].image),fit: BoxFit.fill),
                              border: Border.all(),
                              borderRadius: BorderRadius.circular(35)
                            ),
                          ),
                          Text(lis[index].text),
                        ],
                      ),
                    );
                  },
              ),
            ),
            Divider(),
            Row(
              children: [
                Text("Sale Price Live",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17,color: Colors.red),),
              ],
            ),
            Row(
              children: [
                Text("-25%",style: TextStyle(fontSize: 15),),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Rs.4499",style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold),),
                )
              ],
            ),
            Row(
              children: [
                RichText(
                  text: TextSpan(
                    text: 'M.R.P.: ',
                    style: TextStyle(fontSize: 12),
                    children: const <TextSpan>[
                      TextSpan(text: 'RS.5,999',style: TextStyle(decoration: TextDecoration.lineThrough,fontWeight: FontWeight.bold,fontSize: 15)),
                    ],
                  ),
                )
              ],
            ),
            Divider(),
            Row(
              children: [
               Text("EMI ",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
              Text("from Rs 218.No Cost EMI available.",style: TextStyle(color: Colors.black,fontSize: 15),)],
            ),
            Card(
              //elevation: 10,
              child: ListTile(
                leading: Icon(Icons.percent),
                title: Text("See all offers & discounts",style: TextStyle(fontWeight: FontWeight.bold),),
                trailing: Icon(Icons.arrow_right),
              ),
            ),
            Row(
              children: [
                Text("Total : Rs.4,499",style: TextStyle(fontWeight: FontWeight.bold),)
              ],
            ),
            Row(
              children: [
                Text("free delivery".toUpperCase(),style: TextStyle(color: Colors.blue),)
              ],
            ),
            RichText(
              text: TextSpan(
                style:TextStyle(fontSize: 16),
                children: const <TextSpan>[
                  TextSpan(text: 'Or fastest delivery '),
                  TextSpan(text: 'Tomorrow,16 September.',style: TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(text: 'Order within 1 hr 38 mins.')
                  //TextSpan(text: 'Order within 1 hr 38 mins.')
                ],
              ),
            ),
            Divider(),
            Column(
              children: [
                Row(
                  children: [
                    Text("Ships from       Amazon",style: TextStyle(fontSize: 15),),
                  ],
                ),
                Row(
                  children: [
                    Text("Sold by             Clicktech Retail Private Ltd",style: TextStyle(fontSize: 15),),
                  ],
                ),
              ],
            )
            /*DropdownButton(
                items: [
                  DropdownMenuItem(child: Text("Quantity 1"),value: "Quantity 1",),
                  DropdownMenuItem(child: Text("Quantity 2"),value: "Quantity 2",),
                  DropdownMenuItem(child: Text("Quantity 3"),value: "Quantity 3",),
                ],
                onChanged: dropDowncallBack
            )*/
          ],
        ),
      ),
    );
  }
}

class images
{
  String? image;
  String?text;
  images(this.image,this.text);
}

List lis = data.map((e)=>images(e['image'],e["text"])).toList();

var data = [
  {"image":"assets/phone3.jpg","text":"black"},
  {"image":"assets/phone.jpg","text":"white"},
  {"image":"assets/phone2.jpg","text":"blue"},
  {"image":"assets/phone1.jpg","text":"orange"}
];




class productImage{
  String?image;
  productImage(this.image);
}
List lis1=data1.map((e)=>productImage(e['image'])).toList();
var data1=[
  {"image":"assets/phone1.jpg"},
  {"image":"assets/nature.jpg"},
  {"image":"assets/qwe.jpg"},
  {"image":"assets/phone3.jpg"},
];