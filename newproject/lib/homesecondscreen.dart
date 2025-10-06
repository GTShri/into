import 'package:flutter/material.dart';
import 'package:newproject/ecommercesite4.dart';
import 'package:newproject/flip1.dart';

class homeSecScreen extends StatefulWidget {
  const homeSecScreen({super.key});

  @override
  State<homeSecScreen> createState() => _homeSecScreenState();
}

class _homeSecScreenState extends State<homeSecScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        title: TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.search),
            suffixIcon: SizedBox(
              width: 60,
              child: Row(
                children: [
                  Icon(Icons.flip_camera_ios),
                  Icon(Icons.mic)
                ],
              ),
            ),
            border: OutlineInputBorder(),
            hintText: "Search or ask a question"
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
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                    itemCount: list.length,
                    itemBuilder: (BuildContext Context,int indexes){
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Container(
                              height: 60,
                              width: 80,
                              decoration: BoxDecoration(
                                image: DecorationImage(image:AssetImage(list[indexes].images),fit: BoxFit.fill),
                                border: Border.all(),
                                borderRadius: BorderRadius.circular(15)
                              ),
                            ),
                            Text(list[indexes].text),
                          ],
                        ),
                      );
                    }
                ),
              ),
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