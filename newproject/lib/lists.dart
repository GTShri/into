import 'package:flutter/material.dart';

class Listslist extends StatefulWidget {
  const Listslist({super.key});

  @override
  State<Listslist> createState() => _ListslistState();
}

class _ListslistState extends State<Listslist> {

  List a = [];
  String text ='';

  TextEditingController ctrl = TextEditingController();
  TextEditingController ctrl2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
        TextFormField(controller: ctrl,),
          ElevatedButton(onPressed: (){
          setState(() {
            a.add(ctrl.text);
          });
          }, child: Text("ok")),

          SizedBox(
            height: 400,
            child: ListView.builder(
              itemCount: a.length,
                itemBuilder: (BuildContext,index)
                {
                  return ListTile(
                    title: Text(a[index]),
                    trailing: Container(
                        height: 50,
                        color: Colors.blue,
                        child: Row(
                          children: [
                            SizedBox(
                              width: 270,
                            ),
                            IconButton(onPressed: (){
                              showDialog(
                                  context: context,
                                  builder: (BuildContext){
                                    return SimpleDialog(
                                      children: [
                                        TextFormField(
                                          controller: ctrl2,
                                          onChanged: (value){
                                            text=value;
                                          },
                                        ),
                                        ElevatedButton(onPressed: (){
                                          
                                        }, child: Text("Update"))
                                      ],
                                    );
                                  }
                              );
                            }, icon: Icon(Icons.edit)),
                            IconButton(onPressed: (){
                              setState(() {
                                a.removeAt(index);
                              });
                            }, icon: Icon(Icons.delete))
                          ],
                        )),
                  );
                }
            ),
          ),

        ],
      ),
    );
  }
}
