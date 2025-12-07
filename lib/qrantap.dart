import 'package:flutter/material.dart';
import 'package:qrannkream/suraditels.dart';

class QranTap extends StatelessWidget {
  List<String> names = [
    "البقرة",
    "الانعام",
    "النساء",
    "البقرة",
    "الانعام",
    "النساء",
    "البقرة",
    "الانعام",
    "البقرة",
    "الانعام",
    "النساء",
    "البقرة",
    "الانعام",
    "النساء",
    "البقرة",
    "الانعام",
    "النساء",
    "البقرة",
    "الانعام",
    "النساء",
    "البقرة",
    "الانعام",
    "البقرة",
    "الانعام",
    "النساء",
    "البقرة",
    "الانعام",
    "النساء",
    "البقرة",
    "الانعام",
    "النساء",
    "البقرة",
    "الانعام",
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Image.asset(
            'assets/images/iconqran.png',
            width: 80,
            height: 80,
          ),
          Divider(
            color: Colors.indigo,
            thickness: 1,
          ),
          Text(
            'اسم السورة',
            style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.orangeAccent),
          ),
          Divider(
            color: Colors.indigo,
            thickness: 1,
          ),
          Expanded(
            flex: 2,
            child: ListView.builder(
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.of(context).pushNamed('Sura',
                        arguments:
                            SuraDitelsArgs(name: names[index], index: index));
                  },
                  child: Text(
                    names[index],
                    style: TextStyle(fontSize: 30, color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                );
              },
              itemCount: names.length,
            ),
          ),
        ],
      ),
    );
  }
}
