import 'package:flutter/material.dart';

class homescreen extends StatefulWidget {
  const homescreen({super.key});

  @override
  State<homescreen> createState() => _homescreenState();
}

class _homescreenState extends State<homescreen> {
  final _key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _key,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText:'enter a name'.toUpperCase()
            ),
                validator: (name){
                  if(name==null||name.isEmpty||name.length>=5){
                    return "enter a valid name".toUpperCase();
                  }
                },
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText:'enter a e-mail'.toUpperCase()
                  ),
                  validator: (email){
                    if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email!))
                    {
                      return "enter a valid e-mail".toUpperCase();
                    }
                    return null;
                  },
                ),
              ),
              TextFormField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText:'enter a mobile number'.toUpperCase()
                ),
                validator: (mobnumber){
                  if(!RegExp(r'(^(?:[+0]9)?[0-9]{10,12}$)').hasMatch(mobnumber!))
                  {
                    return "please enter valid mobile number";
                  }
                },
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
          )
      ),
    );
  }
}
