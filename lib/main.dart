import'package:flutter/material.dart';
import 'cc_homePage.dart';
void main()=>runApp(const MyApp());
class MyApp extends StatefulWidget{
  const MyApp({super.key});

  @override
  AppState createState()=> AppState();
  }
  class AppState extends State<MyApp>{
  List<Widget> comps =[CCHomePage(),];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Currecy Converter",
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey,
        appBar: AppBar(
          centerTitle: true,
          title: Text("REALTIME CURRENCY CONVERTER",
            style: TextStyle(
                fontWeight: FontWeight.w700,
            )
            ,
          ),
        backgroundColor: Colors.grey,
        elevation: 0,),
        body: comps[selectedIndex],
      ),
    );
  }
}

