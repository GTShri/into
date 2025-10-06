import 'package:flutter/material.dart';

class gstTax extends StatefulWidget {
  const gstTax({super.key});

  @override
  State<gstTax> createState() => _gstTaxState();
}

class _gstTaxState extends State<gstTax> {

TextEditingController amount=TextEditingController();
TextEditingController tax=TextEditingController();
Exclusive(){
  double amt = double.parse(amount.text);
  double taxes=double.parse(tax.text);
  double amtTax= amt * taxes;
  print(amtTax);
  double TaxCal= amtTax/100;
  print(TaxCal);
  double Total= amt + TaxCal;
  print(Total);

  showDialog(context: context, builder: (context)
  {
    return AboutDialog(
      children: [
        Text("Amount :$amtTax"),
        Text("Excl gst amount: $Total"),
        Text("Gst : $TaxCal")
      ],
    );
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 300,
              width: 380,
              decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(30)
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        controller: amount,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.attach_money),
                          hintText: 'Amount',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(35)
                          )
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        controller: tax,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.calculate),
                            hintText: 'Tax',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(35)
                            )
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          SizedBox(width: 200,),
                          OutlinedButton(onPressed: (){
                            Exclusive();
                          },
                              child: Text("Calculate",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17),)),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
