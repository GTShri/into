
import 'dart:ui';

import 'package:flutter/material.dart';

class newone extends StatelessWidget {
  const newone({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('qwe.jpg')),
          border: Border.all(),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Container(
                height: 400,
                width: 350,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage('qwe.jpg')),
                  border: Border.all(),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage('qwe.jpg')),
                          border: Border.all(),
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                    SizedBox(
                      //height: 300,
                      width: 300,
                      child: TextFormField(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: '...enter e-mail...'.toUpperCase(),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ElevatedButton(onPressed: (){}, child: Text("login".toUpperCase())),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



class qwe extends StatefulWidget {
  const qwe({super.key});

  @override
  State<qwe> createState() => _qweState();
}

class _qweState extends State<qwe> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width:  double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('qwe.jpg')),
          border: Border.all(),
        ),
        child: Column(
          children: [

            Container(
              height: 400,
              width: 350,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage('qwe.jpg')),
                border: Border.all(),
              ),
              child: ClipRRect(
                child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 20,sigmaY: 20),
                    child: Center(child: Text("ok"))),
              )
            ),
          ],
        ),
      ),
    );
  }
}



class Validation extends StatefulWidget {
  const Validation({super.key});

  @override
  State<Validation> createState() => _ValidationState();
}

class _ValidationState extends State<Validation> {


  //final _key = GlobalKey<FormState>();
  final _key=GlobalKey<FormState>();
/////////////////////////////////////////////////////////////////////////
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _key ,
        child: Column(
          children: [
            TextFormField(
              validator: (input){
                if(input ==null || input.isEmpty || input.length<=2)
                  {
                    return 'pls enter valid name ';
                  }
              },
            ),
            TextFormField(
              validator: (input){
                if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(input!))
                  {
                    return "pls enter valid mail";
                  }
                return null;
              },
            ),
            ElevatedButton(onPressed: (){
              if(_key.currentState!.validate())
                {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("valid")));
                }
            }, child: Text("Login")),
          ],
        ),
      ),
    );
  }
}
