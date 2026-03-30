import 'package:flutter/material.dart';
import 'package:hello_world/FoodOrderUI.dart';
import 'package:hello_world/modiul12/navActivity.dart';
import 'package:hello_world/practice/cnbtom.dart';
import 'package:hello_world/practice/listme.dart';
import 'package:hello_world/practice/tapMe.dart';
import 'package:hello_world/practice/textFiledFile.dart';
import 'package:hello_world/practice/themeData.dart';
import 'package:hello_world/practice/themme.dart';


class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My First App',
      debugShowCheckedModeBanner: false,
      home: CustomStatefulTabBar(),
themeMode:  ThemeMode.system,
    );
  }
}