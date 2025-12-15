import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _go(BuildContext context, String route) {
    Navigator.pop(context);
    Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.cyanAccent),
            child: Text(
              "Menu Bài Tập",
              style: TextStyle(color: Colors.black, fontSize: 20),
            ),
          ),

          ListTile(
            title: const Text("Home"),
            onTap: () => _go(context, "/home"),
          ),
          ListTile(
            title: const Text("Bài 1 - BMI"),
            onTap: () => _go(context, "/bai1"),
          ),
          ListTile(
            title: const Text("Bài 2 - Login"),
            onTap: () => _go(context, "/bai2"),
          ),
          ListTile(
            title: const Text("Bài 3 - Count Numbers"),
            onTap: () => _go(context, "/bai3"),
          ),
          ListTile(
            title: const Text("Bài 4 - Countdown"),
            onTap: () => _go(context, "/bai4"),
          ),
          ListTile(
            title: const Text("Bài 5 - Hello World"),
            onTap: () => _go(context, "/bai5"),
          ),
          ListTile(
            title: const Text("Bài 6 - Places"),
            onTap: () => _go(context, "/bai6"),
          ),
          ListTile(
            title: const Text("Bài 7 - Classroom"),
            onTap: () => _go(context, "/bai7"),
          ),
          ListTile(
            title: const Text("Bài 8 - Travel"),
            onTap: () => _go(context, "/bai8"),
          ),
          ListTile(
            title: const Text("Bài 9 - Feedback"),
            onTap: () => _go(context, "/bai9"),
          ),
          ListTile(
            title: const Text("Bài 10 - Register"),
            onTap: () => _go(context, "/bai10"),
          ),
          ListTile(
            title: const Text("Bài 11 - Change Color"),
            onTap: () => _go(context, "/bai11"),
          ),
          ListTile(
            title: const Text("Bài 12 - Product API"),
            onTap: () => _go(context, "/bai12"),
          ),
          ListTile(
            title: const Text("Bài 13 - News API"),
            onTap: () => _go(context, "/bai13"),
          ),
          ListTile(
            title: const Text("Bài 14 - User Login (API)"),
            onTap: () => _go(context, "/bai14"),
          ),
        ],
      ),
    );
  }
}
