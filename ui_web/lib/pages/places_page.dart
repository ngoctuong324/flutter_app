import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class MyPlaces extends StatelessWidget {
  const MyPlaces({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(), // Thêm Drawer
      appBar: AppBar(
        title: const Text("Bài 6 - Places"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Column(children: [block1(), block2(), block3(), block4()]),
    );
  }

  Widget block1() {
    var src =
        "https://images.unsplash.com/photo-1559586616-361e18714958?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
    return Image.network(
      src,
      width: double.infinity,
      height: 300,
      fit: BoxFit.cover,
    );
  }

  Widget block2() {
    var title = "Merzouga in the early morning";
    var subtitle = "Sahara, Merzouga, Morocco";
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ],
          ),
          Column(
            children: [
              Row(
                children: const [
                  Icon(Icons.star, color: Colors.red, size: 28),
                  SizedBox(width: 4),
                  Text("41"),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget block3() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          buildButton(Icons.call, 'CALL'),
          buildButton(Icons.near_me, 'ROUTE'),
          buildButton(Icons.share, 'SHARE'),
        ],
      ),
    );
  }

  Widget buildButton(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.blue,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget block4() {
    var data =
        "Merzouga in the early morning is a breathtaking sight. As the first light of dawn touches the golden sand dunes, the desert slowly comes to life. The air is cool and peaceful, and the sky glows with soft shades of pink and orange. Camel caravans move silently across the dunes, and the gentle breeze carries the fresh scent of the desert. It’s a magical moment that captures the true beauty and tranquility of Merzouga.";
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(data),
    );
  }
}
