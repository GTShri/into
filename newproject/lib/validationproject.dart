import 'package:flutter/material.dart';

class screenhomepage extends StatefulWidget {
  const screenhomepage({super.key});
//successfully completed tasks.
  @override
  State<screenhomepage> createState() => _screenhomepageState();
}

class _screenhomepageState extends State<screenhomepage> {
  final _formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        title: Text("gt academy".toUpperCase(),style: TextStyle(fontSize: 25),),
        backgroundColor: Colors.lightBlueAccent,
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
        child: Center(
          child: Form(
            key: _formkey,
            child: Container(
              height: 310,
              width: 380,
              decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'ENTER A NAME',suffixStyle: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      validator: (inputName){
                        if(inputName==null||inputName.isEmpty||inputName.length<3){
                          return 'ENTER A VALID NAME';
                        }
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'ENTER A PASSWORD',
                      ),
                      validator: (password){
                        if(password==null||password.isEmpty||password.length<10||password.length>10){
                          return 'ENTER A VALID PASSWORD';
                        }
                      },
                    ),
                  ),
                  SizedBox(
                    width: 350,
                    child: TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'ENTER AN EMAIL ADDRESS'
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
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      decoration: InputDecoration(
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
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(onPressed: (){
                      if(_formkey.currentState!.validate()){
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content :Text("LOGIN")));
                      }
                    }, child: Text("login".toUpperCase())),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
