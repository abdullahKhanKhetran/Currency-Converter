import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CCHomePage extends StatefulWidget {
  @override
  CCState createState() => CCState();
}

class CCState extends State<CCHomePage> {
  TextEditingController CFC = TextEditingController();

  String result = "Wassup buddy, put in some amount to convert";
   Future<double?> fetchExchangeRate(String to,from) async{
     const String api_key = "0fb0e4fae46dc0b2ea95631c";
    final Uri url =  Uri.parse("https://v6.exchangerate-api.com/v6/$api_key/pair/$from/$to");
    final response = await http.get(url);
    if(response.statusCode ==200){
      final data= jsonDecode(response.body);
      return data['conversion_rate']*1.0;
    }
    else{
      return null;
    }
  }
  void calculate() async {
     String newResult = await convert(CFC.text.trim());
    setState(()  {
      result = newResult;
    });
  }

    Future<String> convert(String text) async {
    double? value = (double.tryParse(text));
    double? exchangeRate = await fetchExchangeRate(dropdownValueTo, dropdownValueFrom);
    if (value == null) return "Invalid input 😬";

    double result = value * exchangeRate! ;
    String res = result.toStringAsFixed(2)+"\nExchnage rate : ($exchangeRate)";
    return res; // 2 decimal places
  }
  Future<List<DropdownMenuItem<String>>?> getCurrencies() async{
    const String api_key = "0fb0e4fae46dc0b2ea95631c" ;
    final Uri url = Uri.parse("https://v6.exchangerate-api.com/v6/$api_key/latest/USD");
    final response = await http.get(url);
    if(response.statusCode == 200){
      final Data = jsonDecode(response.body);
      final rates = Data['conversion_rates'] as Map<String,dynamic>;
      final currenciesRaw = rates.keys.toList();
      List<DropdownMenuItem<String>> Curr = [];
      // Curr.add( DropdownMenuItem(child: Text("USD"),value: "USD",));
      for(int i=0;i<currenciesRaw.length;i++){
        Curr.add( DropdownMenuItem(value: currenciesRaw[i],child: Text(currenciesRaw[i])));
      }

      return Curr;
    }
    else
      return null;

  }


List<DropdownMenuItem<String>> currencies =[];
   void setCurrencies() async{
     List<DropdownMenuItem<String>>? cur = await getCurrencies();
     if(cur!=null){
     setState(() {
       currencies = cur;
     });
     }
     else return;
   }
   String dropdownValueTo = "PKR";
  String dropdownValueFrom = "PKR";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setCurrencies();
  }
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 30),
            child: Text(
              result,
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(
            width: 200,
            height: 80,
            child: TextField(
              controller: CFC,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              style: TextStyle(decoration: TextDecoration.none),
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.monetization_on),
                hintText: "Enter the amount",
                hintStyle: TextStyle(color: Colors.black),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(height: 20,
            child: Row(children: [
              Padding(padding: EdgeInsets.only(left:80) ,
                  child:
                  Container(padding: EdgeInsets.only(left: 5,right: 5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10)
                      ),
                      child:
              DropdownButton<String>(items: currencies,
                  hint: Text("from"),
                  value: dropdownValueFrom,
                  // borderRadius: BorderRadius.circular(10),
                  dropdownColor: Colors.cyan,
                  onChanged:(String? newVAl){setState(() {
                    dropdownValueFrom = newVAl!;
                  });}
                )
                )
              )
          ,Padding(padding: EdgeInsets.only(left: 80),
                  child:
                Container(padding: EdgeInsets.only(left: 5,right: 5),
                  decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                 ),
                  child:
                  DropdownButton<String>(items: currencies,
                    hint: Text("to"),
                    value: dropdownValueTo,

                      dropdownColor: Colors.amber,
                      // borderRadius: BorderRadius.circular(10),
                    onChanged:(String? newVAl){setState(() {
                    dropdownValueTo = newVAl!;
                    });}
                  )
                )
              )
            ]
            ),
          ),
          Padding(padding: EdgeInsetsGeometry.directional(top: 15),
          child:
          ElevatedButton(
            onPressed: calculate,
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.white),
                elevation: WidgetStatePropertyAll(7)
            ),
            child: Text(
              "CONVERT",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),
          )
        ],
      ),
    );
  }
}
