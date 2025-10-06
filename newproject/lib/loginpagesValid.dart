import 'dart:ui';

import 'package:flutter/material.dart';

class loginhomescreen extends StatefulWidget {
  const loginhomescreen({super.key});

  @override
  State<loginhomescreen> createState() => _loginhomescreenState();
}

class _loginhomescreenState extends State<loginhomescreen> {
  final _key=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white70,
        title: Center(child: Text("gts".toUpperCase(),style: TextStyle(fontWeight: FontWeight.bold),)),
        leading: Icon(Icons.menu),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.search),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.notifications),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(key: _key,
          child: BackdropFilter(
            filter: ImageFilter.blur(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 270,
                  width: 400,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    //image: DecorationImage(image: AssetImage('qwe.jpg'),fit: BoxFit.fill),
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(45),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextFormField(
                            decoration: InputDecoration(
                              icon: Icon(Icons.person),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              hintText: 'e-mail *'.toUpperCase(),
                            ),
                            validator: (email){
                              if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email!)){
                                return 'enter a valid email';
                              }
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextFormField(
                            decoration: InputDecoration(
                              icon: Icon(Icons.password),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(45)
                              ),
                              hintText: 'password *'.toUpperCase(),
                            ),
                            validator: (password){
                              if(password==null||password.isNotEmpty||password.length<4||password.length>=15){
                                return 'enter a valid password';
                              }
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ElevatedButton(onPressed: (){
                            if(_key.currentState!.validate()){
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("LOGIN")));
                            }
                          }, child: Text("LOGIN")),
                        )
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
