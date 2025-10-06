import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:newproject/loginandvalid1.dart';

class maninscreen extends StatefulWidget {
  const maninscreen({super.key});

  @override
  State<maninscreen> createState() => _maninscreenState();
}

class _maninscreenState extends State<maninscreen> {

  final key=GlobalKey<FormState>();
  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();
  bool loginButtonShow=false;
  loginButton(){
    setState(() {
      email.text.isNotEmpty&&password.text.isNotEmpty?loginButtonShow=true:loginButtonShow=false;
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
          filter: ImageFilter.blur(sigmaY: 20,sigmaX: 20),
          child: Form(
            key: key,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 300,
                    width: 350,
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(35),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextFormField(
                              controller: email,
                              onChanged: (emails){
                                loginButton();
                              },
                              validator: (emailValidation){
                                if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(emailValidation!)){
                                  return 'enter a valid e-mail'.toUpperCase();
                                }
                              },
                              decoration: InputDecoration(
                                icon: Icon(Icons.email_rounded),
                                border: OutlineInputBorder(),
                                hintText: 'enter a e-mail'.toUpperCase(),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextFormField(
                              controller: password,
                              onChanged: (password){
                                loginButton();
                              },
                              validator: (passwordValidation){
                                if(passwordValidation==null||passwordValidation.isEmpty||passwordValidation.length<=8){
                                  return 'enter a valid password'.toUpperCase();
                                }
                              },
                              decoration: InputDecoration(
                                icon: Icon(Icons.password_sharp),
                                border: OutlineInputBorder(),
                                hintText: 'enter a password'.toUpperCase(),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("Forgot Password ?",style: TextStyle(fontSize: 17)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Visibility(
                              visible: loginButtonShow,
                              child: ElevatedButton(onPressed: (){
                                Navigator.push(
                                  context,
                                  MaterialPageRoute<void>(
                                    builder: (context) => const mainscreen2(),
                                  ),
                                );
                                if(key.currentState!.validate()){
                                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("LOGIN")));
                                }
                              }, child: Text("LOGIN")),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
