import 'package:flutter/material.dart';
import 'package:newproject/graAmazon.dart';

class gradColor extends StatefulWidget {
  const gradColor({super.key});

  @override
  State<gradColor> createState() => _gradColorState();
}

class _gradColorState extends State<gradColor> {
  bool loginButton=false;
  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();
  final key=GlobalKey<FormState>();
  visible(){
    setState(() {
      email.text.isNotEmpty&&password.text.isNotEmpty?loginButton=true:loginButton=false;

    });
  }
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text("E-Commerce",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17),),
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: SweepGradient(
              colors: [
                Colors.red,
                Colors.green,
                Colors.blue,
                Colors.yellow,
                Colors.purple
              ],
          )
        ),
        child: Form(
          key: key,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 300,
                width: 380,
                decoration: BoxDecoration(
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(35)
                ),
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
                            return "Enter a valid e-mail";
                          }
                        },
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.person),
                          hintText: "Enter a e-mail",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(35)
                          ),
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
                          if(password==null||password.isEmpty||password.length<4){
                            return "Enter a valid password";
                          }
                        },
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.password),
                          hintText: "Enter a password",
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(35)
                          ),
                        ),
                      ),
                    ),
                    Text("Forgot Password ?",style: TextStyle(fontSize: 17,color: Colors.red),),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Visibility(
                        visible: loginButton,
                        child: ElevatedButton(onPressed: (){
                          if(key.currentState!.validate()){
                            Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (context) => const graAmazonpage(),
                              ),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login")));
                          }
                        }, child: Text("LOGIN")),
                      ),
                    )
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
