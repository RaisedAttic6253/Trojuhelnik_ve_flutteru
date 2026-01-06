import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(MaterialApp(home: Pythagoras()));

class Pythagoras extends StatefulWidget {
  @override
  _PythagorasState createState() => _PythagorasState();
}

class _PythagorasState extends State<Pythagoras> {
  final cA = TextEditingController(), cB = TextEditingController();
  bool isH = false;
  String res = "Zadejte hodnoty";

  void calc() {
    double? a = double.tryParse(cA.text), b = double.tryParse(cB.text);
    setState(() {
      if (a == null || b == null || a <= 0 || b <= 0) res = "Neplatná čísla";
      else if (isH && b <= a) res = "Přepona musí být větší než odvěsna";
      else res = "Výsledek: ${sqrt(isH ? b * b - a * a : a * a + b * b).toStringAsFixed(2)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(children: [
          TextField(controller: cA, decoration: InputDecoration(labelText: "A")),
          TextField(controller: cB, decoration: InputDecoration(labelText: "B")),
          Row(children: [
            Checkbox(value: isH, onChanged: (v) => setState(() => isH = v!)),
            Text("B je přepona")
          ]),
          ElevatedButton(onPressed: calc, child: Text("Spočítat")),
          SizedBox(height: 20),
          Text(res, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
        ]),
      ),
    );
  }
}