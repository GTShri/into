import 'package:flutter/material.dart';

class loginscreens extends StatefulWidget {
  const loginscreens({super.key});

  @override
  State<loginscreens> createState() => _loginscreensState();
}

class _loginscreensState extends State<loginscreens> {


TextEditingController edit=TextEditingController();//this is for email
TextEditingController edit1=TextEditingController();//this is for email password
bool show =false;
final _key=GlobalKey<FormState>();

vis()
{
  setState(() {
    edit.text.isNotEmpty && edit1.text.isNotEmpty ?show=true:show=false;
  });
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        leading: Icon(Icons.menu),
        title: Center(child: Text("gt software".toUpperCase(),style: TextStyle(fontWeight: FontWeight.bold),)),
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
       body: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Form(key: _key,
               child: Container(
                 height: 300,
                 width: 350,
                 decoration: BoxDecoration(
                   color: Colors.red,
                   border: Border.all(),
                   borderRadius: BorderRadius.circular(45)
                 ),
                 child: Padding(
                   padding: const EdgeInsets.all(8.0),
                   child: Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                      Padding(
                           padding: const EdgeInsets.all(8.0),
                           child: TextFormField(
                             controller: edit,
                             onChanged: (i){
                               vis();
                             },
                             decoration: InputDecoration(
                               icon: Icon(Icons.email),
                               border: OutlineInputBorder(),
                               hintText: 'enter a e-mail'.toUpperCase()
                             ), validator: (email){
                             if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email!)){
                               return "enter a valid e-mail".toUpperCase();
                             }
                           },
                           ),
                         ),
                       Padding(
                         padding: const EdgeInsets.all(8.0),
                         child: TextFormField(
                           controller: edit1,
                           onChanged: (i){
                            vis();
                           },
                           decoration: InputDecoration(
                             icon: Icon(Icons.password),
                             border: OutlineInputBorder(),
                             hintText: 'enter a password'.toUpperCase(),
                           ),
                           validator: (password){
                             if(password==null||password.isEmpty||password.length<=10){
                               return "enter a correct password".toUpperCase();
                             }
                           },
                         ),
                       ),
                       Padding(
                         padding: const EdgeInsets.all(8.0),
                         child: Text("forgot Password?".toUpperCase(),style: TextStyle(fontWeight: FontWeight.bold),),
                       ),
                       Padding(
                         padding: const EdgeInsets.all(8.0),
                         child: Visibility(
                           visible: show,
                           child: ElevatedButton(onPressed: (){
                             if(_key.currentState!.validate()){
                               ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("LOGIN")));
                             }
                           }, child: Text("LOGIN")),
                         ),
                       )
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
