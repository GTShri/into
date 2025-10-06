import 'package:flutter/material.dart';

class screen2 extends StatelessWidget {
  const screen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: Container(
       height: double.infinity,
       width: double.infinity,
       decoration: BoxDecoration(
         image: DecorationImage(image: AssetImage('qwe.jpg'),fit: BoxFit.fill),
       ),
       child: Padding(
         padding: const EdgeInsets.all(8.0),
         child: Column(
           children: [
             Row(
               children: [
                 Container(
                   height: 170,
                   width: 170,
                   decoration: BoxDecoration(
                     image: DecorationImage(image: AssetImage('qwe.jpg')),
                     border: Border.all(),
                   ),
                 ),
                 Padding(
                   padding: const EdgeInsets.all(8.0),
                   child: Column(
                     children: [
                       Row(
                         children: [
                           Container(
                             height: 50,
                             width: 50,
                             decoration: BoxDecoration(
                               image: DecorationImage(image: AssetImage('qwe.jpg')),
                               border: Border.all(),
                             ),
                           ),
                           Padding(
                             padding: const EdgeInsets.all(8.0),
                             child: Container(
                               height: 50,
                               width: 50,
                               decoration: BoxDecoration(
                                 image: DecorationImage(image: AssetImage('qwe.jpg')),
                                 border: Border.all(),
                               ),
                             ),
                           )
                         ],
                       ),
                       Row(
                         children: [
                           Container(
                             height: 50,
                             width: 50,
                             decoration: BoxDecoration(
                               image: DecorationImage(image: AssetImage('qwe.jpg')),
                               border: Border.all(),
                             ),
                           ),
                           Padding(
                             padding: const EdgeInsets.all(8.0),
                             child: Container(
                               height: 50,
                               width: 50,
                               decoration: BoxDecoration(
                                 image: DecorationImage(image: AssetImage('qwe.jpg')),
                                 border: Border.all(),
                               ),
                             ),
                           ),
                         ],
                       ),
                     ],
                   ),
                 ),
               ],
             ),
             Column(
               children: [
                 Padding(
                   padding: const EdgeInsets.all(8.0),
                   child: Container(
                     height: 350,
                     width: 400,
                     decoration: BoxDecoration(
                       image: DecorationImage(image: AssetImage('qwe.jpg')),
                       border: Border.all(),
                     ),
                     child: Padding(
                       padding: const EdgeInsets.all(8.0),
                       child: Column(//four box starts from here
                         children: [
                           Row(
                             children: [
                               Column(
                                 children: [
                                   Row(
                                     children: [
                                       Container(
                                         height: 60,
                                         width: 60,
                                         decoration: BoxDecoration(
                                           image: DecorationImage(image: AssetImage('qwe.jpg')),
                                           border: Border.all(),
                                         ),
                                       ),
                                       Padding(
                                         padding: const EdgeInsets.all(8.0),
                                         child: Container(
                                           height: 60,
                                           width: 60,
                                           decoration: BoxDecoration(
                                             image: DecorationImage(image: AssetImage('qwe.jpg')),
                                             border: Border.all(),
                                           ),
                                         ),
                                       )
                                     ],
                                   ),
                                   Row(
                                     children: [
                                       Container(
                                         height: 60,
                                         width: 60,
                                         decoration: BoxDecoration(
                                           image: DecorationImage(image: AssetImage('qwe.jpg')),
                                           border: Border.all(),
                                         ),
                                       ),
                                       Padding(
                                         padding: const EdgeInsets.all(8.0),
                                         child: Container(
                                           height: 60,
                                           width: 60,
                                           decoration: BoxDecoration(
                                             image: DecorationImage(image: AssetImage('qwe.jpg')),
                                             border: Border.all(),
                                           ),
                                         ),
                                       )
                                     ],
                                   ),

                                 ],
                               ),
                               Padding(
                                 padding: const EdgeInsets.all(8.0),
                                 child: Container(
                                   height: 120,
                                   width: 160,
                                   decoration: BoxDecoration(
                                     image: DecorationImage(image: AssetImage('qwe.jpg')),
                                     border: Border.all(),
                                   ),
                                 ),
                               )
                             ],
                           ),
                           Row(
                             children: [
                               Column(
                                 children: [
                                   Container(
                                     height: 60,
                                     width: 120,
                                     decoration: BoxDecoration(
                                       image: DecorationImage(image: AssetImage('qwe.jpg')),
                                       border: Border.all(),
                                     ),
                                   ),
                                   Padding(
                                     padding: const EdgeInsets.all(8.0),
                                     child: Container(
                                       height: 60,
                                       width: 120,
                                       decoration: BoxDecoration(
                                         image: DecorationImage(image: AssetImage('qwe.jpg')),
                                         border: Border.all(),
                                       ),
                                     ),
                                   ),
                                 ],
                               ),
                               Padding(
                                 padding: const EdgeInsets.all(8.0),
                                 child: Container(
                                   height: 120,
                                   width: 160,
                                   decoration: BoxDecoration(
                                     image: DecorationImage(image: AssetImage('qwe.jpg')),
                                     border: Border.all(),
                                   ),
                                 ),
                               )
                             ],
                           ),
                         ],
                       ),
                     ),
                   ),
                 ),
               ],
             )
           ],
         ),
       ),
     ),
    );
  }
}
