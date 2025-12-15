import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class MyRegister extends StatefulWidget {
  const MyRegister({super.key});

  @override
  State<MyRegister> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<MyRegister> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();

  bool _isHiddenPass = true;
  bool _isHiddenConfirm = true;

  final RegExp emailRegex = RegExp(r'^[\w\.-]+@([\w-]+\.)+[a-zA-Z]{2,}$');

  final List<String> validTLDs = [
    'com',
    'net',
    'org',
    'edu',
    'gov',
    'vn',
    'io',
    'tech',
    'online',
    'info',
    'biz',
    'xyz',
    'co',
    'me',
    'us',
    'uk',
    'ca',
    'de',
    'jp',
    'fr',
    'au',
    'ru',
    'ch',
    'it',
  ];

  bool isValidEmail(String email) {
    if (!emailRegex.hasMatch(email)) return false;
    final parts = email.split('.');
    if (parts.isEmpty) return false;
    final tld = parts.last.toLowerCase();
    return validTLDs.contains(tld);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(), // Thêm Drawer
      backgroundColor: const Color(0xfff4f4f8),
      appBar: AppBar(
        title: const Text(
          "Form Đăng ký tài khoản",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Họ tên
                    TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: "Họ tên",
                        prefixIcon: const Icon(
                          Icons.person_outline,
                          color: Colors.black,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return "Vui lòng nhập họ tên";
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    // Email
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: "Email",
                        prefixIcon: const Icon(
                          Icons.email_outlined,
                          color: Colors.black,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return "Vui lòng nhập email";
                        if (!isValidEmail(value))
                          return "Email hoặc tên miền không hợp lệ";
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    // Mật khẩu
                    TextFormField(
                      controller: _passController,
                      obscureText: _isHiddenPass,
                      decoration: InputDecoration(
                        labelText: "Mật khẩu",
                        prefixIcon: const Icon(
                          Icons.lock_outline,
                          color: Colors.black,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isHiddenPass
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () =>
                              setState(() => _isHiddenPass = !_isHiddenPass),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return "Vui lòng nhập mật khẩu";
                        if (value.length < 6) return "Mật khẩu phải ≥ 6 ký tự";
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    // Xác nhận mật khẩu
                    TextFormField(
                      controller: _confirmPassController,
                      obscureText: _isHiddenConfirm,
                      decoration: InputDecoration(
                        labelText: "Xác nhận mật khẩu",
                        prefixIcon: const Icon(
                          Icons.lock_outline,
                          color: Colors.black,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isHiddenConfirm
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () => setState(
                            () => _isHiddenConfirm = !_isHiddenConfirm,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return "Vui lòng xác nhận mật khẩu";
                        if (value != _passController.text)
                          return "Mật khẩu không khớp";
                        return null;
                      },
                    ),
                    const SizedBox(height: 30),
                    // Button đăng ký
                    SizedBox(
                      width: 180,
                      height: 45,
                      child: ElevatedButton.icon(
                        icon: const Icon(
                          Icons.person_add_alt_1,
                          color: Colors.white,
                        ),
                        label: const Text("Đăng ký"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Đăng ký thành công!"),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
