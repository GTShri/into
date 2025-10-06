import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:newproject/navigationPush.dart';

class validationNavi extends StatefulWidget {
  const validationNavi({super.key});

  @override
  State<validationNavi> createState() => _validationNaviState();
}

class _validationNaviState extends State<validationNavi> {

  bool loginButtonshow =false;
  final _key=GlobalKey<FormState>();
  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();

  visible(){
    setState(() {
      email.text.isNotEmpty&&password.text.isNotEmpty?loginButtonshow=true:loginButtonshow=false;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('qwe.jpg'),fit: BoxFit.fill),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaY: 20,sigmaX: 20),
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
                    borderRadius: BorderRadius.circular(35),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextFormField(
                              controller: email,
                              onChanged: (value){
                                visible();
                              },
                              validator: (email){
                                if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email!)){
                                  return 'enter a valid e-mail'.toUpperCase();
                                }
                              },
                              decoration: InputDecoration(
                                icon: Icon(Icons.email),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(35),
                                ),
                                hintText: 'enter a e-mail'.toUpperCase(),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            width: 360,
                            child: TextFormField(
                              controller: password,
                              onChanged: (values){
                                visible();
                              },
                              validator: (password){
                                if(password==null||password.isEmpty||password.length<=8){
                                  return 'enter a password'.toUpperCase();
                                }
                              },
                              decoration: InputDecoration(
                                icon: Icon(Icons.password),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(35),
                                ),
                                hintText: 'enter a password'.toUpperCase(),
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("forgot password ?".toUpperCase(),style: TextStyle(fontWeight: FontWeight.bold),),
                        ),
                        Visibility(
                          visible: loginButtonshow,
                          child: ElevatedButton(onPressed: (){
                            if(_key.currentState!.validate()){
                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (context) => const navigatingTOnextScr(),
                                ),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("LOGIN",style: TextStyle(fontWeight: FontWeight.bold),)));
                            }
                          }, child: Text("LOGIN")),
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
