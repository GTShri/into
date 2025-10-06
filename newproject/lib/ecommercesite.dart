import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:newproject/ecommercesite1.dart';
import 'package:newproject/ecommercesite4.dart';

class site1 extends StatefulWidget {
  const site1({super.key});

  @override
  State<site1> createState() => _site1State();
}

class _site1State extends State<site1> {

  final key =GlobalKey<FormState>();
  bool loginbutton=false;
  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();
  LoginVisible(){
    email.text.isNotEmpty&&password.text.isEmpty?loginbutton=true:loginbutton=false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: key,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 270,
                width: 350,
                decoration: BoxDecoration(
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(35)
                ),
                child: Padding(//this line is used to arrange the field box
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                         Padding(//this padding is used for email
                          padding: const EdgeInsets.all(8.0),
                          child: TextFormField(
                            controller: email,
                            onChanged: (email){
                              LoginVisible();
                            },
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: "enter a e-mail".toUpperCase(),prefixIcon: Icon(Icons.person),
                            ),
                            validator: (email){
                              if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email!)){
                                return "enter a valid e-mail".toUpperCase();
                              }
                            },
                          ),
                        ),
                      Padding(//this padding is used for password
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(
                          controller: password,
                          onChanged: (password){
                            LoginVisible();
                          },
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: "enter a password".toUpperCase(),prefixIcon: Icon(Icons.password),
                          ),
                          validator: (password){
                            if(password==null||password.isEmpty||password.length<3){
                              return "enter a valid password".toUpperCase();
                            }
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Forgot Password ?",style: TextStyle(fontWeight: FontWeight.bold,),),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                          child: ElevatedButton(onPressed: (){
                            if(key.currentState!.validate()){
                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (context) => const site4(),
                                ),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("LOGIN")));
                            }
                          }, child: Text("LOGIN")),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
