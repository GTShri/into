import 'package:flutter/material.dart';
import 'package:newproject/main.dart';
import 'package:newproject/navigationbar.dart';

class navigationproject extends StatefulWidget {
  const navigationproject({super.key});

  @override
  State<navigationproject> createState() => _navigationprojectState();
}

class _navigationprojectState extends State<navigationproject> {

  final _key=GlobalKey<FormState>();

  bool loginButton=false;

  TextEditingController show=TextEditingController();
  TextEditingController vis=TextEditingController();

  visible(){
    setState(() {
      show.text.isNotEmpty&&vis.text.isNotEmpty?loginButton=true:loginButton=false;
    });
  }

final emptyscreen=[
  Text("GT"),
  navighationbar(),
];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(key: _key,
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
                  borderRadius: BorderRadius.circular(45),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        controller: show,
                        onChanged: (a){
                          visible();
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(35)
                          ),
                          hintText: 'e-mail *'.toUpperCase(),
                        ),
                        validator: (email){
                          if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email!)){
                            return 'enter a valid name'.toUpperCase();
                      }
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        controller: vis,
                        onChanged: (a){
                          visible();
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(35)
                          ),
                          hintText: 'password *'.toUpperCase(),
                        ),
                        validator: (password){
                          if(password==null||password.isEmpty||password.length<4||password.length>=15){
                            return 'enter a correct password'.toUpperCase();
                          }
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Visibility(
                        visible: loginButton,
                        child: ElevatedButton(onPressed: (){
                          if(_key.currentState!.validate()){
                            Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (context) => const navigationproject(),
                              ),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("LOGIN")));
                          }
                        },
                            child: Text("LOGIN")),
                      ),
                    ),
                      /*BottomNavigationBar(items: [
                      BottomNavigationBarItem(icon: Icon(Icons.home),label: "HOME"),
                      BottomNavigationBarItem(icon: Icon(Icons.person),label: "PROFILE")
                    ]),*/
                  ],
                ),
              ),
            ),
          ],
        ),

      ),
    );
  }
}


/*child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Padding(
padding: const EdgeInsets.all(8.0),
child: Container(
height: 350,
width: 360,
decoration: BoxDecoration(
border: Border.all(),
borderRadius: BorderRadius.circular(35),
),
child: Padding(
padding: const EdgeInsets.all(8.0),
child: TextFormField(
decoration: InputDecoration(
icon: Icon(Icons.email),
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(45)
),
hintText: 'enter a e-mail*'.toUpperCase(),
),
),
),
),
),
],
),*/
