import 'package:flutter/material.dart';

class Module9_3 extends StatelessWidget {
  const Module9_3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.blue.shade300,
        title: Text('My Love'),
        foregroundColor: Colors.white,

        centerTitle: true,

      ),

      backgroundColor: Colors.amber,

      body: Center(
        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(

              style: ElevatedButton.styleFrom(
                 backgroundColor: Colors.blue,
                 foregroundColor: Colors.white,
                 shadowColor: Colors.black,
                 elevation: 10,
                 shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                 ),


                  
              ),


              

              onPressed: ()=> print('object'), 

              child: Text('My Button')),


            IconButton(
              iconSize: 100,
              color: Colors.white,
              tooltip: 'My love for your',
              splashColor: Colors.blue,
              highlightColor: Colors.blue,
              
              
              onPressed: ()=>print('object'), 
              icon: Icon(Icons.delete)
            
            
            ),


          ElevatedButton.icon(
            onPressed: ()=> print('object'),
           label: Icon(Icons.call),

           style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 32, 255, 39),
            foregroundColor: Colors.white,
            iconSize: 50,
            minimumSize: const Size(200, 50),
            side: const BorderSide(
              color: Colors.white,
              width: 1.5,
              style: BorderStyle.solid,
              strokeAlign: BorderSide.strokeAlignOutside,
             
            
            )
          

           ),

           onLongPress: () => print('hello world'),
           
           
           ),

           SizedBox(height: 10,),


          OutlinedButton(
            onPressed: ()=> print('he3ll'),
            style: OutlinedButton.styleFrom(
              side: BorderSide(
                color: Colors.white,
                width: 2,
                
              ),
              foregroundColor: Colors.white,
              shadowColor: Colors.black
            ), 
            child: Text('Í Hate Tamanna'),
            
            ),


            Icon(Icons.favorite,size: 50,color: Colors.white,),

            TextButton(onPressed: ()=> print('hello'),
             child: Text('Read more..'),

            
             
             ),


             GestureDetector(
              onTap: () => print('single tab'),
              onDoubleTap: () => print('double tap'),
              onLongPress: () => print('long pressed'),
              child: Text('This is the text'),
             ),

             InkWell(
              onTap: () => print('single tab'),
              onDoubleTap: () => print('this is double tap'),
              child: Text('text hello orld'), 
             ),


             SizedBox(
          width: double.infinity,
          height:160,
          child: ElevatedButton(onPressed: ()=>'', child: Text('data')),

             )



           

        

          ],

      
        ),
      ),

 
      



    );
  }
}