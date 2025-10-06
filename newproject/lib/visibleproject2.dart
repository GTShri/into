import 'package:flutter/material.dart';

class loginscr extends StatefulWidget {
  const loginscr({super.key});

  @override
  State<loginscr> createState() => _loginscrState();
}

class _loginscrState extends State<loginscr> {

  TextEditingController show=TextEditingController();
  TextEditingController show1=TextEditingController();
  TextEditingController show3 =TextEditingController();
  TextEditingController show4=TextEditingController();

  final _key=GlobalKey<FormState>();
  bool loginButton=false;

  visible(){
    setState(() {
      show.text.isNotEmpty&&show1.text.isNotEmpty&&show3.text.isNotEmpty&&show4.text.isNotEmpty?loginButton=true:loginButton=false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: _key,
              child: Container(
                height: 450,
                width: 360,
                decoration: BoxDecoration(
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(45),
                ),
                child:
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextFormField(
                              controller: show,
                              onChanged: (i){
                                visible();
                              },
                              decoration: InputDecoration(
                                icon: Icon(Icons.person),
                                border: OutlineInputBorder(),
                                hintText: 'enter a  name'.toUpperCase(),
                              ),
                              validator: (name){
                                if(name==null||name.isNotEmpty||name.length<=4){
                                  return "ENTER  A VALID NAME";
                                }
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextFormField(
                              controller: show1,
                              onChanged: (i){
                                visible();
                              },
                              decoration: InputDecoration(
                                icon: Icon(Icons.password),
                                border: OutlineInputBorder(
                                ),
                                hintText: 'enter a  password'.toUpperCase(),
                              ),
                              validator: (password){
                                if(password==null||password.isNotEmpty||password.length<3||password.length<=15){
                                  return "ENTER A VALID PASSSWORD";
                                }
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextFormField(
                              controller: show3,
                              onChanged: (i){
                                visible();
                              },
                              decoration: InputDecoration(
                                icon: Icon(Icons.email),
                                border: OutlineInputBorder(),
                                hintText: 'enter a e-mail'.toUpperCase(),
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
                              controller: show4,
                              onChanged: (i){
                                visible();
                              },
                              decoration: InputDecoration(
                                icon: Icon(Icons.phone),
                                border: OutlineInputBorder(),
                                hintText: 'enter a  phonenumber'.toUpperCase(),
                              ),
                              validator: (phonenumber){
                                if(!RegExp(r'(^(?:[+0]9)?[0-9]{10,12}$)').hasMatch(phonenumber!))
                                {
                                  return "please enter valid mobile number".toUpperCase();
                                }
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Visibility(
                              visible:loginButton,
                              child: ElevatedButton(onPressed: (){
                                if(_key.currentState!.validate()){
                                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("LOGIN")));
                                }
                              }, child: Text("LOGIN")),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
