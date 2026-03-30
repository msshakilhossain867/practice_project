import 'package:flutter/material.dart';
import 'package:hello_world/practice/textFiledFile.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello bd',
      home: Textfiledfile(),

      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.green,
        primarySwatch: Colors.green,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),

        scaffoldBackgroundColor: Colors.red,

        appBarTheme: AppBarTheme(

          backgroundColor: Colors.red,
          //other stylis for ontime 
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(

          )

        ),

        inputDecorationTheme: InputDecorationTheme(

        ),
        textTheme: TextTheme(),

    




      ),

          darkTheme: ThemeData(
    brightness: Brightness.dark,  // ডার্ক মোড
    primarySwatch: Colors.deepPurple,
  ),
  themeMode: ThemeMode.system,    // ফোনের সেটিংস অনুযায়ী থিম বদলাবে
 


    );
  }
}