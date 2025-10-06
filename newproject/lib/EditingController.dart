import 'package:flutter/material.dart';

class textcontroller extends StatefulWidget {
  const textcontroller({super.key});

  @override
  State<textcontroller> createState() => _textcontrollerState();
}

class _textcontrollerState extends State<textcontroller> {

  final first = TextEditingController();

  String val1="",val2="",optr="";

  bool clk = false;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black38,
      body: Column(
       // mainAxisAlignment: MainAxisAlignment.center,
        children: [
         TextFormField(controller: first,),
         SizedBox(height: 30,),
         Row(
           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
           children: [
             ElevatedButton(onPressed: (){

               if(clk)
                 {
                   val2 = "1";
                   first.text = val2;
                 }else
                   {
                     val1 = "1";
                     first.text = val1;
                   }

             }, child: Text("1")),
             ElevatedButton(onPressed: (){
               if(clk)
               {
                 val2 = "2";
                 first.text = val2;
               }else
               {
                 val1 = "2";
                 first.text = val1;
               }
             }, child: Text("2")),
             ElevatedButton(onPressed: (){
               first.text = "+";
               optr = "+";
               clk = true;
             }, child: Text("+")),
             ElevatedButton(onPressed: (){
              if(optr=="+")
                {
                  int a = int.parse(val1);
                  int b = int.parse(val2);

                  int res = a + b;

                  first.text = res.toString();


                }
             }, child: Text("=")),
           ],
         )
        ],
      ),
    );
  }
}


