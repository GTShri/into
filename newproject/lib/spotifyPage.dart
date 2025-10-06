import 'package:flutter/material.dart';

class spotifyPages1 extends StatefulWidget {
  const spotifyPages1({super.key});

  @override
  State<spotifyPages1> createState() => _spotifyPages1State();
}

class _spotifyPages1State extends State<spotifyPages1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: NestedScrollView(
          headerSliverBuilder: (BuildContext,bool){
            return [
              SliverAppBar(
                expandedHeight: 440,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                          colors: [
                            Colors.grey,Colors.red,Colors.white12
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
                              prefixIcon: Icon(Icons.search_rounded,size: 30,),
                              suffixIcon: Icon(Icons.mic,size: 30,),
                              border: OutlineInputBorder(),
                              hintText: "Find on this page",suffixStyle: TextStyle(color: Colors.blue)
                            ),
                          ),
                        ),
                        Container(
                          height: 200,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage('spotify.jpg'),fit: BoxFit.fill),
                            borderRadius: BorderRadius.circular(34)
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              RichText(
                                text: TextSpan(
                                  style:TextStyle(fontSize: 15) ,
                                  children: const <TextSpan>[
                                    TextSpan(text: 'Pakka Intros of our'),
                                    TextSpan(text: ' Kollywood Heroes!',style: TextStyle(fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              RichText(
                                text: TextSpan(
                                  style:TextStyle(fontSize: 15) ,
                                  children: const <TextSpan>[
                                    TextSpan(text: 'Cover :'),
                                    TextSpan(text: ' New Tamil Songs',style: TextStyle(fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage('spotifylogo.jpeg'),fit: BoxFit.fill),
                                borderRadius: BorderRadius.circular(50)
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: RichText(
                                text: TextSpan(
                                  style:TextStyle(fontSize: 15) ,
                                  children: const <TextSpan>[
                                    TextSpan(text: 'Made for :'),
                                    TextSpan(text: ' Karthikeyan',style: TextStyle(fontWeight: FontWeight.bold)),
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
                                height: 50,
                                width: 50,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.white),
                                  borderRadius: BorderRadius.circular(15),
                                  image: DecorationImage(image: AssetImage('dummy.jpg'),fit: BoxFit.fill)
                                ),
                              ),
                            ),
                            Icon(Icons.add_circle,size: 30,),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Icon(Icons.arrow_circle_down,size: 30,),
                            ),
                            Icon(Icons.more_horiz_rounded,size: 30,),
                            SizedBox(width: 120,),
                            Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Icon(Icons.shuffle_rounded),
                                ),
                                Icon(Icons.play_circle_fill_outlined,color: Colors.green,size: 40,)
                              ],
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ];
          },
        body: ListView.builder(
          itemCount: list.length,
            scrollDirection: Axis.vertical,
            itemBuilder: (BuildContext context,int indexes){
              return ListTile(
                title: Text(list[indexes].text,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                subtitle: Text(list[indexes].text1,style: TextStyle(fontSize: 18,color: Colors.white),),
              leading: SizedBox(
                height: 50,
                width: 50,
                child: Image.asset(list[indexes].image,fit: BoxFit.fill,)
              ),
                trailing: Icon(Icons.more_horiz_sharp),
              );
            }
        ),
      ),
    );
  }
}
class spotify{
  String?image;
  String?text;
  String?text1;
  spotify(this.image,this.text,this.text1);
}
List list=imageText.map((e)=>spotify(e['image'],e['text'],e['text1'])).toList();

var imageText=[
  {"image":"assets/phone.jpg","text":"Powerhouse(from Coolie)","text1":"Anirudh"},
  {"image":"assets/spotify.jpg","text":"Alaporan Tamizhan(from Mersal)","text1":"A.R.Rahman"},
  {"image":"assets/phone2.jpg","text":"Hukum Tiger(Jailer)","text1":"Anirudh"},
  {"image":"assets/phone3.jpg","text":"Adharu Adharu(Ennai Arinthal)","text1":"Santosh Narayanan"},
  {"image":"assets/nature.jpg","text":"Bang Bang Bang(Anjaan)","text1":"Yuvan Shankar Raja"},
  {"image":"assets/spotify.jpg","text":"Alaporan Tamizhan(from Mersal)","text1":"A.R.Rahman"},
  {"image":"assets/phone2.jpg","text":"Hukum Tiger(Jailer)","text1":"Anirudh"},
  {"image":"assets/phone3.jpg","text":"Adharu Adharu(Ennai Arinthal)","text1":"Santosh Narayanan"},
  {"image":"assets/nature.jpg","text":"Bang Bang Bang(Anjaan)","text1":"Yuvan Shankar Raja"}
];