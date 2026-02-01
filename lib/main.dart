import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.red,
        appBar: AppBar(
          title: const Center(
            child: Text('Dicee', style: TextStyle(color: Colors.white60)),
          ),
          backgroundColor: Colors.red,
        ),
        body: const Diceepage(),
      ),
    );
  }
}

class Diceepage extends StatefulWidget {
  const Diceepage({super.key});

  @override
  State<Diceepage> createState() => _DiceepageState();
}

class _DiceepageState extends State<Diceepage> {
  int leftDiceNum = 5;
  int rightDiceNum = 1;
  void randomizer() {
    leftDiceNum = Random().nextInt(6) + 1;
    rightDiceNum = Random().nextInt(6) + 1;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: [
          Expanded(
            child: TextButton(
              onPressed: () {
                setState(() {
                  randomizer();
                });
              },
              child: Image.asset('images/dice$leftDiceNum.png'),
            ),
          ),
          Expanded(
            child: TextButton(
              onPressed: () {
                setState(() {
                  randomizer();
                });
              },
              child: Image.asset('images/dice$rightDiceNum.png'),
            ),
          ),
        ],
      ),
    );
  }
}
