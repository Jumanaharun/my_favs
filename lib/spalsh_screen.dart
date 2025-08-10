import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_projects/homepage.dart';
import 'package:google_fonts/google_fonts.dart';

class SpalshScreen extends StatefulWidget {
  const SpalshScreen({super.key});

  @override
  State<SpalshScreen> createState() => _SpalshScreenState();
}

class _SpalshScreenState extends State<SpalshScreen> {

  //2 async used whenever we want the page to be loaded to another page, not stuck
  startTimer () async
  {
    //3 page gonna remain for 5 sec
    Timer (Duration(seconds: 5), (){

      //4 to go to next page, pushReplacement used instead of push so that no back option
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Homepage()));
    }


    );

  }

  // 5 a function of stateful widget
  // whenever a page of stateful widget opens, this is the function that gets called first
  // so whatever is in it, gets executed
  @override
  void initState() {

    // 6 we call the start function from here

    // TODO: implement initState
    super.initState();

    startTimer();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset("assets/images/Pearl.jpg", height: 200, width: 200,),
        
            SizedBox(height: 10,),
        
            Text("My favourites", style: GoogleFonts.acme(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.teal
            )),
        
            SizedBox(height: 10,),
        
            CircularProgressIndicator(
              color: Colors.teal,
            )
          ],
        ),
      ),
    );
  }
}

