import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar:  AppBar(

        title: Text('My love'),
    
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 10,

        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Colors.amber,Colors.orangeAccent],
            begin:  Alignment.topLeft,
            end: Alignment.bottomRight,

            )
          ),
        ),

        leading: IconButton(onPressed: ()=>print('click buttom'),
         icon: Icon(Icons.menu)),





      ),
    );
    
  }
}