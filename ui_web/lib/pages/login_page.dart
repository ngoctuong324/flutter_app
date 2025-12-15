import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class MyLogin extends StatefulWidget {
  const MyLogin({super.key});

  @override
  State<MyLogin> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<MyLogin> {
  String username = "";
  String password = "";
  String errorUser = "";
  String errorPass = "";
  bool showPass = false;

  void handleLogin() {
    setState(() {
      errorUser = "";
      errorPass = "";

      if (username.isEmpty) {
        errorUser = "Vui lòng nhập tên người dùng";
      }

      if (password.isEmpty) {
        errorPass = "Vui lòng nhập mật khẩu";
      } else if (password.length < 6) {
        errorPass = "Mật khẩu phải ≥ 6 ký tự";
      }

      if (errorUser.isEmpty && errorPass.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text("Đăng nhập thành công"),
            backgroundColor: Colors.green,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),

      appBar: AppBar(
        title: const Text("Bài 2 - Form đăng nhập"),
        backgroundColor: Colors.lightBlue,
      ),

      backgroundColor: const Color(0xfffaf0ff),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                onChanged: (value) => username = value,
                decoration: InputDecoration(
                  labelText: "Tên người dùng",
                  prefixIcon: const Icon(Icons.person, color: Colors.black87),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              if (errorUser.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 5, left: 5),
                  child: Text(
                    errorUser,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),

              const SizedBox(height: 25),

              TextField(
                onChanged: (value) => password = value,
                obscureText: !showPass,
                decoration: InputDecoration(
                  labelText: "Mật khẩu",
                  prefixIcon: const Icon(Icons.lock, color: Colors.black87),
                  suffixIcon: IconButton(
                    icon: Icon(
                      showPass ? Icons.visibility : Icons.visibility_off,
                      color: Colors.black54,
                    ),
                    onPressed: () => setState(() => showPass = !showPass),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              if (errorPass.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 5, left: 5),
                  child: Text(
                    errorPass,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),

              const SizedBox(height: 35),

              Center(
                child: ElevatedButton.icon(
                  onPressed: handleLogin,
                  icon: const Icon(Icons.login, color: Colors.white),
                  label: const Text(
                    "Đăng nhập",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue,
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 35,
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
