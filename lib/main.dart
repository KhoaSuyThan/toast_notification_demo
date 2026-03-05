import 'package:flutter/material.dart';
import 'package:toast_notification/toast_notification.dart';
import 'package:toast_notification/ToasterController.dart';
import 'package:toast_notification/ToasterType.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final ToasterController toasterController = ToasterController();
  final TextEditingController userController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  bool isLoading = false;

  void showToast(ToasterType type, String message) {
    ToastMe(
      text: message,
      type: type,
      controller: toasterController,
    ).showToast(context);
  }

  void showSuccess(String message) {
    ToastMe(
      text: message,
      type: ToasterType.Check,
      controller: toasterController,
      backgroundColor: Colors.green,
      iconColor: Colors.white,
      textColor: Colors.white,
    ).showToast(context);
  }

  void showError(String message) {
    ToastMe(
      text: message,
      type: ToasterType.Error,
      controller: toasterController,
      backgroundColor: Colors.red,
      iconColor: Colors.white,
      textColor: Colors.white,
    ).showToast(context);
  }

  void showLoading(String message) {
    ToastMe(
      text: message,
      type: ToasterType.Loading,
      controller: toasterController,
      backgroundColor: Colors.lightBlueAccent,
      iconColor: Colors.white,
      textColor: Colors.white,
    ).showToast(context);
  }

  void login() async {
    String username = userController.text.trim();
    String password = passController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      showError("Vui lòng nhập đủ thông tin");
      return;
    }

    showLoading("Đang đăng nhập...");

    await Future.delayed(const Duration(seconds: 2));

    if (username == "admin" && password == "123") {
      showSuccess("Đăng nhập thành công!");
    } else {
      showError("Sai tài khoản hoặc mật khẩu");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4A90E2), Color(0xFF9013FE)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 30),
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 20,
                    color: Colors.black26,
                    offset: Offset(0, 10),
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.shopping_bag,
                    size: 70,
                    color: Color(0xFF4A90E2),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "MyShop",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: userController,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.person),
                      labelText: "Username",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: passController,
                    obscureText: true,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock),
                      labelText: "Password",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4A90E2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: isLoading
                          ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                          : const Text(
                        "Đăng nhập",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}