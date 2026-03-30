import 'package:flutter/material.dart';



class MyThemeApp extends StatefulWidget {
  const MyThemeApp({super.key});

  @override
  State<MyThemeApp> createState() => _MyThemeAppState();
}

class _MyThemeAppState extends State<MyThemeApp> {
  // থিম মোড কন্ট্রোল করার জন্য একটি ভেরিয়েবল
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Theme Switcher',
      
      // ১. লাইট থিম কনফিগারেশন
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      
      // ২. ডার্ক থিম কনফিগারেশন
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.deepPurple,
      ),
      
      // ৩. বর্তমান মোড সিলেক্ট করা
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      
      home: Scaffold(
        appBar: AppBar(title: const Text('Theme Switcher')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _isDarkMode ? 'এখন ডার্ক মোড' : 'এখন লাইট মোড',
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 20),
              
              // ৪. থিম পরিবর্তন করার সুইচ
              Switch(
                value: _isDarkMode,
                onChanged: (value) {
                  setState(() {
                    _isDarkMode = value; // স্টেট আপডেট করা
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}