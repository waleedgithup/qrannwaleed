import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'القران الكريم',
          style: TextStyle(color: Colors.deepPurple),
        ),
        backgroundColor: Colors.black26,
      ),
    );
  }
}
