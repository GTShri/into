import 'package:flutter/material.dart';

class visibilitywidg extends StatefulWidget {
  const visibilitywidg({super.key});

  @override
  State<visibilitywidg> createState() => _visibilitywidgState();
}

class _visibilitywidgState extends State<visibilitywidg> {


  bool show = false;

  TextEditingController ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: ctrl,
              onChanged: (i)
              {
                setState(() {
                  ctrl.text.isNotEmpty ? show = true : show = false;
                });
              },
            ),
            Visibility(
                visible: show,
                child: ElevatedButton(onPressed: (){}, child: Text("data"))),
            
            
            // Visibility(
            //   visible: show,
            //   child: Padding(
            //     padding: const EdgeInsets.all(8.0),
            //     child: Container(
            //       height: 270,
            //       width: 400,
            //       decoration: BoxDecoration(
            //         color: Colors.blueGrey,
            //         border: Border.all(),
            //         borderRadius: BorderRadius.circular(35),
            //       ),
            //     ),
            //   ),
            // ),
            // ElevatedButton(onPressed: (){
            //  setState(() {
            //    show = !show;  
            //  });
            // }, child: Text("ok"))
          ],
        ),
      ),
    );
  }
}
