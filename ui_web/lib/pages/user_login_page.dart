import 'package:flutter/material.dart';
import 'package:ui_web/pages/user_home_page.dart';
import '../../api/auth_api.dart';
import '../../widgets/app_drawer.dart';

class UserLoginPage extends StatefulWidget {
  const UserLoginPage({super.key});

  @override
  State<UserLoginPage> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<UserLoginPage> {
  String username = "";
  String password = "";
  String errorUser = "";
  String errorPass = "";
  bool showPass = false;

  final AuthAPI api = AuthAPI();

  void handleLogin() async {
    setState(() {
      errorUser = "";
      errorPass = "";
    });

    if (username.trim().isEmpty) errorUser = "Vui lòng nhập tên người dùng";
    if (password.trim().isEmpty) errorPass = "Vui lòng nhập mật khẩu";
    if (errorUser.isNotEmpty || errorPass.isNotEmpty) {
      setState(() {});
      return;
    }

    bool ok = await api.login(username, password);
    print("Login success: $ok");
    print("User: ${api.getUser()}");

    final user = api.getUser();
    if (user != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => UserHomePage(user: user)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Sai username hoặc password"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(title: const Text("Bài 14 - User Login")),
      backgroundColor: const Color(0xfffaf0ff),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 80),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  "Form Đăng nhập",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.lightBlue,
                  ),
                ),
              ),
              const SizedBox(height: 60),
              TextField(
                onChanged: (v) => username = v,
                decoration: InputDecoration(
                  labelText: "Tên người dùng",
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              if (errorUser.isNotEmpty)
                Text(errorUser, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 20),
              TextField(
                onChanged: (v) => password = v,
                obscureText: !showPass,
                decoration: InputDecoration(
                  labelText: "Mật khẩu",
                  prefixIcon: const Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(
                      showPass ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () => setState(() => showPass = !showPass),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              if (errorPass.isNotEmpty)
                Text(errorPass, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 40),
              Center(
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.login),
                  label: const Text("Đăng nhập"),
                  onPressed: handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue,
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 40,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
