import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ShowsDetails extends StatefulWidget {

  // 1 we have to bring 3 thimngs: name, image, desc of each shows
  //declare them
  final String name, image, desc;

  // 2 when the req var are passed from prev page, they're received by the constructor below
  const ShowsDetails({super.key, required this.name, required this.image, required this.desc});

  @override
  State<ShowsDetails> createState() => _ShowsDetailsState();
}

class _ShowsDetailsState extends State<ShowsDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white
        ),
        title: Text("Shows Details", style: TextStyle(
          color:  Colors.white,
          fontWeight: FontWeight.bold
        )),
        backgroundColor: Colors.teal,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            //for image
            Row(
              children: [
                Image.asset("assets/images/${widget.image}",
                  width: MediaQuery.sizeOf(context).width/3, //to fit the width of screen, no matter varying size
                  height: MediaQuery.sizeOf(context).height,
                  fit: BoxFit.fitWidth, // fixes the size of image acc to screen even if small
                )
              ],
            ),

            //for title
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center, //to position the title at the centre
              children: [
                Container(
                  height: 100,
                  width: MediaQuery.sizeOf(context).width,
                  color: Colors.cyanAccent,
                  child: Text(
                    widget.name,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.acme(
                      color: Colors.white,
                      fontSize: 20
                    ),
                  ),
                )
              ],
            ),

            //for description
            Row(
              children: [
                // Flexible: so that writing auto goes to next line
                Flexible(
                  //padding so that writing is not touching the edges of screen, and some space bet writing and edges
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                      child: Text(widget.desc, style: GoogleFonts.acme(fontSize: 20),)),
                )
              ],
            )



          ],
        ),
      ),

    );
  }
}
