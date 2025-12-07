import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SuraDitels extends StatefulWidget {
  @override
  State<SuraDitels> createState() => _SuraDitelsState();
}

class _SuraDitelsState extends State<SuraDitels> {
  List<String> ns = [];

  @override
  Widget build(BuildContext context) {
    var arg = ModalRoute.of(context)?.settings.arguments as SuraDitelsArgs;
    if (ns.isEmpty) {
      loadfile(arg.index);
    }
    return Stack(children: [
      Image.asset('assets/images/homeIMG1.jpg',
          width: double.infinity, height: double.infinity, fit: BoxFit.fill),
      Scaffold(
        appBar: AppBar(title: Text(arg.name)),
        body: ListView.builder(
            itemBuilder: (context, index) {
              return Text(ns[index]);
            },
            itemCount: ns.length),
      )
    ]);
  }

  void loadfile(int index) async {
    String containt =
        await rootBundle.loadString('assets/filetxt/${index + 1}.txt');

    List<String> lines = containt.split('\n');
    ns = lines;
    setState(() {});
  }
}

class SuraDitelsArgs {
  String name;

  int index;

  SuraDitelsArgs({required this.name, required this.index});
}
