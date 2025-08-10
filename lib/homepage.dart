import 'package:flutter/material.dart';
import 'package:flutter_projects/constant.dart';
import 'package:flutter_projects/shows_details.dart';
import 'package:google_fonts/google_fonts.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( backgroundColor: Colors.teal,
        title: Text("My Favourites", style: GoogleFonts.acme(
          color: Colors.white
        ),)
        ,
      ),

      body: GridView.count(crossAxisCount: 2,
      mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        children: [
          GestureDetector(
        onTap: ()
      {
          Navigator.push(context, MaterialPageRoute(builder: (context)=> ShowsDetails( name: anime1, image: image1, desc: desc1, )));
      },

            child: Card(
                    elevation: 20,
              color: Colors.grey,
              margin: EdgeInsets.all(20),
              child: Container(
              
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.cyanAccent,
              
                ),
              
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.animation_rounded,
                      size: 100,
                      color: Colors.white,
                    ),
                    SizedBox(height: 10,),
                    
                    Text( anime1, style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20
                    )
              
                    ),
                  ],
                ),
              ),
            ),
          ),

          GestureDetector(
            onTap: ()
            {
              Navigator.push(context, MaterialPageRoute(builder: (context)=> ShowsDetails( name: anime2, image: image2, desc: desc2, )));
            },

            child: Card(
              elevation: 20,
              color: Colors.grey,
              margin: EdgeInsets.all(20),
              child: Container(

                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.cyanAccent,

                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.note_add_sharp,
                      size: 100,
                      color: Colors.white,
                    ),
                    SizedBox(height: 10,),

                    Text( anime2, style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20
                    )

                    ),
                  ],
                ),
              ),
            ),
          ),

          GestureDetector(
            onTap: ()
            {
              Navigator.push(context, MaterialPageRoute(builder: (context)=> ShowsDetails( name: anime3, image: image3, desc: desc3, )));
            },

            child: Card(
              elevation: 20,
              color: Colors.grey,
              margin: EdgeInsets.all(20),
              child: Container(

                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.cyanAccent,

                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.panorama_photosphere,
                      size: 100,
                      color: Colors.white,
                    ),
                    SizedBox(height: 10,),

                    Text( anime3, style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20
                    )

                    ),
                  ],
                ),
              ),
            ),
          ),

          GestureDetector(
            onTap: ()
            {
              Navigator.push(context, MaterialPageRoute(builder: (context)=> ShowsDetails( name: anime4, image: image4, desc: desc4, )));
            },

            child: Card(
              elevation: 20,
              color: Colors.grey,
              margin: EdgeInsets.all(20),
              child: Container(

                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.cyanAccent,

                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.boy_sharp,
                      size: 100,
                      color: Colors.white,
                    ),
                    SizedBox(height: 10,),

                    Text( anime4, style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20
                    )

                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 1 has appbar,
// 2 Body structure: GridView.count is used instead of .Builder because there are only few items,
//and not too many
// for 2 columns, crossAxisCount=2
// GridView contains Container as children

// 3 Card is wrapped with gesture so that it goes to another page on click
// GestureDetector is used cuz Card has no onTap function
// decorate card with color, elevation and margin


//4 many gestures for each show
