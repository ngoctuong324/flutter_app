import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class MyBmi extends StatefulWidget {
  const MyBmi({super.key});

  @override
  State<MyBmi> createState() => _MyBmiState();
}

class _MyBmiState extends State<MyBmi> {
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  double? bmi;
  String classification = "";

  void calculateBMI() {
    final double? height = double.tryParse(heightController.text);
    final double? weight = double.tryParse(weightController.text);

    if (height == null || weight == null || height <= 0) {
      setState(() {
        bmi = null;
        classification = "Dữ liệu không hợp lệ!";
      });
      return;
    }

    final double result = weight / (height * height);

    setState(() {
      bmi = double.parse(result.toStringAsFixed(2));

      if (bmi! < 18.5) {
        classification = "Thiếu cân";
      } else if (bmi! < 24.9) {
        classification = "Bình thường";
      } else if (bmi! < 29.9) {
        classification = "Thừa cân";
      } else {
        classification = "Béo phì";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      backgroundColor: const Color(0xffeaf4f4),

      appBar: AppBar(
        backgroundColor: const Color(0xff0f8a5f),
        title: const Text(
          "Tính chỉ số BMI",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Chiều cao (m)",
                prefixIcon: const Icon(Icons.height),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Cân nặng (kg)",
                prefixIcon: const Icon(Icons.monitor_weight),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton.icon(
              onPressed: calculateBMI,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff0f8a5f),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              icon: const Icon(Icons.calculate, color: Colors.white),
              label: const Text(
                "Tính BMI",
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 35),

            if (bmi != null) ...[
              Text(
                "Chỉ số BMI: $bmi",
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Phân loại: $classification",
                style: const TextStyle(color: Colors.red, fontSize: 18),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
