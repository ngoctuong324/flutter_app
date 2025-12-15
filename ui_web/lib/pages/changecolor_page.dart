import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class MyChangeColor extends StatefulWidget {
  const MyChangeColor({super.key});

  @override
  State<MyChangeColor> createState() => _MyChangeColorState();
}

class _MyChangeColorState extends State<MyChangeColor> {
  Color bgColor = Colors.purple;
  int currentIndex = 5;

  List<Color> listColor = [
    Colors.red,
    Colors.tealAccent,
    Colors.pinkAccent,
    Colors.orange,
    Colors.teal,
    Colors.purple,
  ];

  List<String> listColorString = [
    'Red',
    'Teal Accent',
    'Pink Accent',
    'Orange',
    'Teal',
    'Purple',
  ];

  void _changeColor() {
    var rand = Random();
    int numberRandom = rand.nextInt(listColor.length);
    setState(() {
      currentIndex = numberRandom;
      bgColor = listColor[currentIndex];
    });
  }

  void _resetColor() {
    setState(() {
      currentIndex = 5;
      bgColor = listColor[currentIndex];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(), // Thêm Drawer
      appBar: AppBar(
        title: const Text("Change Color App"),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Container(
        color: bgColor,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Current Color",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                listColorString[currentIndex],
                style: const TextStyle(fontSize: 22, color: Colors.white),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: _changeColor,
                    child: const Text("Change Color"),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: _resetColor,
                    child: const Text("Reset"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
