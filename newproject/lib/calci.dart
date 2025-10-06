import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  final first = TextEditingController();

  String value1="",value2="",operator="";
  bool click=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black38,
      body: Column(
        children: [
          SizedBox(
            height: 300,
          ),
          TextFormField(controller: first,),
          SizedBox(height: 30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                height: 50,
                  child: ElevatedButton(onPressed: (){
                    if(click){
                      value2+="0";
                      first.text=value2;
                    }
                    else{
                      value1+="0";
                      first.text=value1;
                    }
                  }, child: Text("0",style: TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold),))),
              SizedBox(
                height: 50,
                  child: ElevatedButton(onPressed: (){
                    if(click){
                      value2="1";
                      first.text=value2;
                    }
                    else{
                      value1="1";
                      first.text=value1;
                    }
                  }, child: Text("1",style: TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold),))),
              SizedBox(
                height: 50,
                  child: ElevatedButton(onPressed: (){
                    if(click){
                      value2="2";
                      first.text=value2;
                    }
                    else{
                      value1="2";
                      first.text=value1;
                    }
                  }, child: Text("2",style: TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold),))),
              SizedBox(
                height: 50,
                  child: ElevatedButton(onPressed: (){
                    first.text = "+";
                    operator = "+";
                    click = true;
                  }, child: Text("+",style: TextStyle(fontSize: 30,color: Colors.orange,fontWeight: FontWeight.bold),))),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  height: 50,
                    child: ElevatedButton(onPressed: (){
                      if(click){
                        value2="3";
                        first.text=value2;
                      }
                      else{
                        value1="3";
                        first.text=value1;
                      }
                    }, child: Text("3",style: TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold),))),
                SizedBox(
                  height: 50,
                    child: ElevatedButton(onPressed: (){
                      if(click){
                        value2="4";
                        first.text=value2;
                      }
                      else{
                        value1="4";
                        first.text=value1;
                      }
                    }, child: Text("4",style: TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold),))),
                SizedBox(
                  height: 50,
                    child: ElevatedButton(onPressed: (){
                      if(click){
                        value2="5";
                        first.text=value2;
                      }
                      else{
                        value1="5";
                        first.text=value1;
                      }
                    }, child: Text("5",style: TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold),))),
                SizedBox(
                  height: 50,
                    child: ElevatedButton(onPressed: (){
                      first.text = "-";
                      operator = "-";
                      click = true;
                    }, child: Text("-",style: TextStyle(fontSize: 30,color: Colors.orange,fontWeight: FontWeight.bold),))),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  height: 50,
                    child: ElevatedButton(onPressed: (){
                      if(click){
                        value2="6";
                        first.text=value2;
                      }
                      else{
                        value1="6";
                        first.text=value1;
                      }
                    }, child: Text("6",style: TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold),))),
                SizedBox(
                  height: 50,
                    child: ElevatedButton(onPressed: (){
                      if(click){
                        value2="7";
                        first.text=value2;
                      }
                      else{
                        value1="7";
                        first.text=value1;
                      }
                    }, child: Text("7",style: TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold),))),
                SizedBox(
                  height: 50,
                    child: ElevatedButton(onPressed: (){
                      if(click){
                        value2="8";
                        first.text=value2;
                      }
                      else{
                        value1="8";
                        first.text=value1;
                      }
                    }, child: Text("8",style: TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold),))),
                SizedBox(
                  height: 50,
                    child: ElevatedButton(onPressed: (){
                      first.text = "/";
                      operator = "/";
                      click = true;
                    }, child: Text("/",style: TextStyle(fontSize: 30,color: Colors.orange,fontWeight: FontWeight.bold),))),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  height: 50,
                    child: ElevatedButton(onPressed: (){
                      if(click){
                        value2="9";
                        first.text=value2;
                      }
                      else{
                        value1="9";
                        first.text=value1;
                      }
                    }, child: Text("9",style: TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold),))),
                SizedBox(
                  height: 50,
                    child: ElevatedButton(onPressed: (){
                      first.text = "*";
                      operator = "*";
                      click = true;
                    }, child: Text("*",style: TextStyle(fontSize: 30,color: Colors.orange,fontWeight: FontWeight.bold),))),
                SizedBox(
                  height: 50,
                    child: ElevatedButton(onPressed: (){
                      first.text = ".";
                      operator = ".";
                      click = true;
                    }, child: Text(".",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),))),
                SizedBox(height:50,
                    child: ElevatedButton(onPressed: (){
                      if(operator=="+")
                      {
                        int a = int.parse(value1);
                        int b = int.parse(value2);
                        int res = a + b;
                        first.text = res.toString();
                      }
                      if(operator=="-"){
                        int a = int.parse(value1);
                        int b = int.parse(value2);
                        int res = a - b;
                        first.text = res.toString();
                      }
                      if(operator=="/"){
                        int a = int.parse(value1);
                        int b = int.parse(value2);
                        double res = a / b;
                        first.text = res.toString();
                      }
                      if(operator=="*"){
                        int a = int.parse(value1);
                        int b = int.parse(value2);
                        int res = a * b;
                        first.text = res.toString();
                      }
                      if(operator=="%"){
                        int a = int.parse(value1);
                        int b = int.parse(value2);
                        int res = a % b;
                        first.text = res.toString();
                      }
                    }, child: Text("=",style: TextStyle(fontSize: 30,color: Colors.orange,fontWeight: FontWeight.bold),))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
