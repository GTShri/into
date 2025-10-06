import 'dart:math';

import 'package:flutter/material.dart';

class BMI extends StatefulWidget {
  const BMI({super.key});

  @override
  State<BMI> createState() => _BMIState();
}

class _BMIState extends State<BMI> {
  TextEditingController weight = TextEditingController();
  TextEditingController height = TextEditingController();

  BmiCalculate(){
    double wt = double.parse(weight.text);
    double ht = double.parse(height.text);
    print("Weight:$wt");
    print("Height:$ht");
    double convertionHeight = ht/100;
    print("ConvertionHeight:$convertionHeight");
    double heightSquare = convertionHeight*convertionHeight;
    print("heightsqaure:$heightSquare");
    double BMI = wt/heightSquare;
    print("BMI:$BMI");

    showModalBottomSheet(
        context: context,
        builder: (BuildContext){
          return Container(
            height: 380,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("BMI Calculator",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 27),),
                SizedBox(
                  height: 40,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text("Category",style: TextStyle(fontWeight: FontWeight.bold),),
                      SizedBox(
                        width: 230,
                      ),
                      Text("Difference",style: TextStyle(fontWeight: FontWeight.bold),)
                    ],
                  ),
                ),
                Divider(
                  thickness: 7,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text("Normal"),
                      SizedBox(
                        width: 240,
                      ),
                      Text("18.5-24.9")
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text("Overweight"),
                      SizedBox(
                        width: 220,
                      ),
                      Text("25-29.9")
                    ],
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                Text("BMI is : $BMI",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 24),),
                SizedBox(
                  height: 40,
                ),
                IconButton.outlined(onPressed: (){
                  Navigator.pop(BuildContext);
                },
                    icon: Icon(Icons.cancel))
              ],
            ),
          );
        }
    );

    // showDialog(
    //     context: context,
    //     builder: (context){
    //       return AboutDialog(
    //         children: [
    //           Text("Weight:$wt"),
    //           Text("Height:$ht"),
    //           Text("BMI:$BMI")
    //         ],
    //       );
    //     }
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 300,
              width: 350,
              decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(40)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      controller: weight,
                      keyboardType: const TextInputType.numberWithOptions(),
                      decoration: InputDecoration(
                        hintText: 'Enter Weight here ',
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      controller: height,
                      keyboardType: const TextInputType.numberWithOptions(),
                      decoration: InputDecoration(
                        hintText: 'Enter Height here',
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: OutlinedButton(
                        onPressed: (){
                      BmiCalculate();
                    }, child: Text("Calculate")),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
