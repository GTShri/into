import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:newproject/satsecproject.dart';
//successfully completed the task project.
class loginpages extends StatefulWidget {
  const loginpages({super.key});

  @override
  State<loginpages> createState() => _loginpagesState();
}

class _loginpagesState extends State<loginpages> {
final _key=GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.black,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('qwe.jpg'),fit: BoxFit.fill),
        ),
        child: Form(
          key: _key,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 270,
                    width: 400,
                    decoration: BoxDecoration(
                        image: DecorationImage(image: AssetImage('qwe.jpg')),
                        border: Border.all(),
                        borderRadius: BorderRadius.circular(35)
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(35),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child:
                        BackdropFilter(//this line is used to blur full background images
                          filter: ImageFilter.blur(sigmaY: 20,sigmaX: 20),
                          child: Column(
                            children: [
                              /*Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: TextFormField(
                                  decoration: InputDecoration(
                                    icon: Icon(Icons.person),
                                    border: OutlineInputBorder(),
                                    hintText: 'enter a name'.toUpperCase()
                                  ),
                                  validator: (inputName){
                                    if(inputName==null||inputName.isEmpty||inputName.length>3||inputName.length<3){
                                      return "enter a valid name".toUpperCase();
                                    }
                                  },
                                ),
                              ),*/
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: TextFormField(
                                  decoration: InputDecoration(
                                      icon: Icon(Icons.email),
                                      border: OutlineInputBorder(),
                                      hintText: 'enter a valid e-mail'.toUpperCase()
                                  ),
                                  validator: (email){
                                    if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email!)){
                                      return "enter a valid e-mail".toUpperCase();
                                    }
                                  },
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: TextFormField(
                                  decoration: InputDecoration(
                                    icon: Icon(Icons.password),
                                    border: OutlineInputBorder(),
                                    hintText: 'enter a password'.toUpperCase()
                                  ),
                                  validator: (password){
                                    if(password==null||password.isEmpty||password.length<=10){
                                      return "enter a correct password".toUpperCase();
                                    }
                                  },
                                ),
                              ),
            
                              /*Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: TextFormField(
                                  decoration: InputDecoration(icon: Icon(Icons.phone),
                                      border: OutlineInputBorder(),
                                      hintText:'enter a mobile number'.toUpperCase()
                                  ),
                                  validator: (mobnumber){
                                    if(!RegExp(r'(^(?:[+0]9)?[0-9]{10,12}$)').hasMatch(mobnumber!))
                                    {
                                      return "please enter valid mobile number".toUpperCase();
                                    }
                                  },
                                ),
                              ),*/
                              Text("Forgot Password ?"),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ElevatedButton(onPressed: (){
            
            
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute<void>(
                                      builder: (context) => const newone(),
                                    ),
                                  );
            
                                  // if(_key.currentState!.validate()){
                                  //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("LOGIN")));
                                  // }
                                }, child: Text("LOGIN")),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                GestureDetector(
                    onTap: ()
                    {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => const newone(),
                        ),
                      );
                    },
                    child: Container(height: 100,width: 100,color: Colors.red,))

              ],
            ),
          ),
        ),
      ),
    );
  }
}
