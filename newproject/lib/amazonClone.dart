import 'package:flutter/material.dart';

class amazonClo extends StatefulWidget {
  const amazonClo({super.key});

  @override
  State<amazonClo> createState() => _amazonCloState();
}

class _amazonCloState extends State<amazonClo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow[400],
        title: TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.search_rounded),
            suffixIcon: SizedBox(
              width: 70,
              child: Row(
                children: [
                  Icon(Icons.dirty_lens_outlined),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(Icons.mic_rounded),
                  )
                ],
              ),
            ),
            border: OutlineInputBorder(),
            hintText: 'Search or ask a question'
          ),
        ),
        actions: [
          Icon(Icons.qr_code_scanner_sharp)
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 80,
            child: ListView.builder(
              itemCount: list.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context,int index){
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage(list[index].image),fit: BoxFit.fill),
                            border: Border.all(),
                            // borderRadius: BorderRadius.circular(50)
                          ),
                        ),
                        Text(list[index].texts)
                      ],
                    ),
                  );
                }
            ),
          ),
        ],
      ),
    );
  }
}
class amazon{
  String?image;
  String?texts;
  amazon(this.image,this.texts);
}
List list=insert.map((e)=>amazon(e['image'],e['texts'])).toList();
var insert=[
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