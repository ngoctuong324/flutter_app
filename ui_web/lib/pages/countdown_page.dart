import 'package:flutter/material.dart';
import 'dart:async';
import '../widgets/app_drawer.dart';

class CountdownApp extends StatefulWidget {
  const CountdownApp({super.key});

  @override
  State<CountdownApp> createState() => _CountdownAppState();
}

class _CountdownAppState extends State<CountdownApp> {
  final TextEditingController _secondsController = TextEditingController(
    text: '60',
  );
  int _initialTime = 60;
  int _currentCountdown = 60;
  Timer? _timer;
  bool _isRunning = false;

  @override
  void initState() {
    super.initState();
    _initialTime = int.tryParse(_secondsController.text) ?? 0;
    _currentCountdown = _initialTime;
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remaining = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remaining.toString().padLeft(2, '0')}';
  }

  void _showSnack(String msg, {Color color = Colors.green}) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(msg), backgroundColor: color));
  }

  void _startTimer() {
    if (_isRunning) {
      _pauseTimer();
      return;
    }

    final parsed = int.tryParse(_secondsController.text);

    if (parsed == null || parsed <= 0) {
      _showSnack("Vui lòng nhập số giây hợp lệ (> 0).", color: Colors.red);
      return;
    }

    if (_currentCountdown == 0) {
      _currentCountdown = parsed;
      _initialTime = parsed;
    } else {
      _initialTime = parsed;
    }

    setState(() {
      _isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_currentCountdown > 0) {
          _currentCountdown--;
        } else {
          _timer?.cancel();
          _isRunning = false;
          _showSnack("Hết thời gian!", color: Colors.blue);
        }
      });
    });
  }

  void _pauseTimer() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _showSnack("Đã tạm dừng.", color: Colors.orange);
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _initialTime = int.tryParse(_secondsController.text) ?? 0;
      _currentCountdown = _initialTime;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _secondsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color timerColor = _isRunning
        ? (_currentCountdown > 10 ? Colors.green : Colors.orange)
        : Colors.grey;

    bool canReset = _currentCountdown != _initialTime || _isRunning;

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          "Bài 4 - Countdown Timer",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              const Text("Nhập số giây:", style: TextStyle(fontSize: 18)),
              const SizedBox(height: 10),

              TextField(
                controller: _secondsController,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                enabled: !_isRunning,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                style: const TextStyle(fontSize: 24, color: Colors.deepPurple),
                onChanged: (text) {
                  if (!_isRunning) {
                    setState(() {
                      _initialTime = int.tryParse(text) ?? 0;
                      _currentCountdown = _initialTime;
                    });
                  }
                },
              ),

              const SizedBox(height: 40),

              Text(
                _formatTime(_currentCountdown),
                style: TextStyle(
                  fontSize: 72,
                  fontWeight: FontWeight.bold,
                  color: timerColor,
                ),
              ),

              const SizedBox(height: 50),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildButton(
                    onPressed: _startTimer,
                    label: _isRunning ? "Tạm dừng" : "Bắt đầu",
                    icon: _isRunning ? Icons.pause : Icons.play_arrow,
                    color: _isRunning ? Colors.orange : Colors.green,
                  ),
                  const SizedBox(width: 20),
                  _buildButton(
                    onPressed: canReset ? _resetTimer : null,
                    label: "Đặt lại",
                    icon: Icons.refresh,
                    color: Colors.blueGrey,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton({
    required VoidCallback? onPressed,
    required String label,
    required IconData icon,
    required Color color,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 26),
      label: Text(label, style: const TextStyle(fontSize: 18)),
      style: ElevatedButton.styleFrom(
        backgroundColor: onPressed != null ? color : Colors.grey,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 14),
      ),
    );
  }
}
