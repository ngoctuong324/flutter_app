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
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.cyanAccent),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage('assets/img/logo.jpg'),
                ),
                const SizedBox(width: 16),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Nguyễn Ngọc Tường",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "MSV: 22T1020505",
                      style: TextStyle(color: Colors.black54, fontSize: 14),
                    ),
                  ],
                ),
              ],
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
            title: const Text("Bài 14 - User Login API"),
            onTap: () => _go(context, "/bai14"),
          ),
        ],
      ),
    );
  }
}
