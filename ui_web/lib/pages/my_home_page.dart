import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text("Bài 5 - Hello World / Column"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const Center(
              child: Text(
                "Hello World",
                style: TextStyle(color: Colors.red, fontSize: 20),
              ),
            ),
            const Icon(Icons.heart_broken, color: Colors.red, size: 100),
            const Text(
              "Goodbye World",
              style: TextStyle(color: Colors.blue, fontSize: 80),
            ),
          ],
        ),
      ),
    );
  }
}
