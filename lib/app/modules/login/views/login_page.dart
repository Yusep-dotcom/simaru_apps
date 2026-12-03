import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/login_controller.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi Controller
    
    return Scaffold(
      appBar: AppBar(title: const Text('Login Page')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Halaman Login',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),
              TextField(
                controller: controller.emailController,
                decoration: InputDecoration(
                  label: Text('Masukan Email Anda'),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: controller.passController,
                decoration: InputDecoration(
                  label: Text('Masukan Password Anda'),
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),

              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  controller.login();
                },
                child: Text('Masuk', style: TextStyle(color: Colors.black)),
              ),
              const SizedBox(height: 50),
              ElevatedButton(
                onPressed: () => Get.offNamed('/dashboard'),
                child: const Text('Ke Dashboard (Masuk)'),
              ),
              TextButton(
                onPressed: () => Get.toNamed('/register'),
                child: const Text('Ke Halaman Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
