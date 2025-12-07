import 'package:flutter/material.dart';
import 'package:qrannkream/homescreen.dart';
import 'package:qrannkream/mythemedata.dart';
import 'package:qrannkream/suraditels.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: 'Home', //first page
      routes: {
        'Home': (context) => HomeScreen(),
        'Sura': (context) => SuraDitels(),
      },
      theme: MyThemeData.lightmode,
    );
  }
}
