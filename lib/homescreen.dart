import 'package:flutter/material.dart';
import 'package:qrannkream/hdathtap.dart';
import 'package:qrannkream/qrantap.dart';
import 'package:qrannkream/subhatap.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  int selectedindex = 0;
  List<Widget> taps = [SubhaTap(), QranTap(), HdathTap()];

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Image.asset('assets/images/homeIMG1.jpg',
          width: double.infinity, height: double.infinity, fit: BoxFit.fill),
      Scaffold(
        appBar: AppBar(title: Text('قران كريم')),
        bottomNavigationBar: BottomNavigationBar(
            currentIndex: selectedindex,
            onTap: (index) {
              selectedindex = index;
              setState(() {});
            },
            items: [
              BottomNavigationBarItem(
                  icon: Image.asset('assets/images/subhaIcon.jpeg',
                      height: 35, width: 35),
                  label: 'subha'),
              BottomNavigationBarItem(
                  icon: Image.asset('assets/images/qranIcon.png',
                      height: 35, width: 35),
                  label: 'qran'),
              BottomNavigationBarItem(
                  icon: Image.asset('assets/images/hdathIcon.jpg',
                      height: 35, width: 35),
                  label: 'hdath'),
            ] //items

            ),
        body: taps[selectedindex],
      ),
    ] //children
        );
  }
}
