import 'package:flutter/material.dart';

class Md10 extends StatelessWidget {
  const Md10({super.key});

  @override
  Widget build(BuildContext context) {

    Size screenSize=MediaQuery.of(context).size;
    double width=screenSize.width;
    double height=screenSize.height;
    final Orientation orientation=MediaQuery.of(context).orientation;
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.amber.shade100,
      ),

      body: Center(

      
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            SizedBox(height: 10,),
          
            Container(
              color: Colors.amber,
              height: height*.7,
              width: width*.7,
              
              
              
            )
          ],
        ),
      ),
    );

   
  }
}