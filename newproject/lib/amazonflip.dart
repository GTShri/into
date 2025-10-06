import 'package:flutter/material.dart';

class phonepage extends StatefulWidget {
  const phonepage({super.key});

  @override
  State<phonepage> createState() => _phonepageState();
}

class _phonepageState extends State<phonepage> {
  bool emailPassword=false;
  final key=GlobalKey<FormState>();
  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();

  visible(){
    email.text.isEmpty&&password.text.isNotEmpty?emailPassword=true:emailPassword=false;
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
                height: 300,
                width: 400,
                decoration: BoxDecoration(
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(35)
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
                          onChanged: (email){
                            visible();
                          },
                          validator: (email){
                            if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email!)){
                              return "enter a valid email".toUpperCase();
                            }
                          },
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.person),
                            border: OutlineInputBorder(),
                            hintText: "enter a email".toUpperCase()
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(
                          controller: password,
                          onChanged: (password){
                            visible();
                          },
                          validator: (password){
                            if(password==null||password.isEmpty||password.length<5){
                              return "enter a valid email".toUpperCase();
                            }
                          },
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.password_sharp),
                              border: OutlineInputBorder(),
                              hintText: "enter a password".toUpperCase()
                          ),
                        ),
                      ),
                      Text("Forgot Password ?",style: TextStyle(fontSize: 17),),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton(onPressed: (){
                          if(key.currentState!.validate()){
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("LOGIN")));
                          }
                        }, child: Text("LOGIN")),
                      )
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
