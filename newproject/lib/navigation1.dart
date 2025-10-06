import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class navig1 extends StatefulWidget {
  const navig1({super.key});

  @override
  State<navig1> createState() => _navig1State();
}

class _navig1State extends State<navig1> {

  final _key=GlobalKey<FormState>();
  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();
  bool loginbuttons=false;
  visibleButton(){
    setState(() {
      email.text.isNotEmpty&&password.text.isNotEmpty?loginbuttons=true:loginbuttons=false;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('qwe.jpg'),fit: BoxFit.fill),
          border: Border.all(),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20,sigmaY: 20),
          child: Form(
            key: _key,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 300,
                  width: 360,
                  decoration: BoxDecoration(
                    border: Border.all(),
                    borderRadius:BorderRadius.circular(45),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      //mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextFormField(
                              controller: email,
                              onChanged: (email){
                                visibleButton();
                              },
                              validator: (email){
                                if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email!)){
                                  return 'enter a valid e-mail **'.toUpperCase();
                                }
                              },
                              decoration: InputDecoration(
                                icon: Icon(Icons.email),
                                border: OutlineInputBorder(),
                                hintText: 'enter a e-mail'.toUpperCase(),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 330,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextFormField(
                              controller: password,
                              onChanged: (password){
                                visibleButton();
                              },
                              validator: (password){
                                if(password==null||password.isNotEmpty||password.length<4||password.length>=13){
                                  return 'enter a valid password'.toUpperCase();
                                }
                              },
                              decoration: InputDecoration(
                                icon: Icon(Icons.password),
                                border: OutlineInputBorder(),
                                hintText: 'enter a password'.toUpperCase(),
                              ),
                            ),
                          ),
                        ),
                        Text("Forgot Password ?",style:TextStyle(fontSize: 17)),
                        Visibility(
                          visible: loginbuttons,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ElevatedButton(onPressed: (){
                              if(_key.currentState!.validate()){
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("LOGIN")));
                              }
                            },
                                child: Text("LOGIN")),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
